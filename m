From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: fix precedence for or operator
Date: Fri, 17 Mar 2023 11:51:49 +0000
Message-ID: <194222.c1473717009@nixpkgs.nixlore.dev>
In-Reply-To: <194222@nixpkgs.nixlore.dev>
References: <194222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194222#issuecomment-1473717009
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbit TL;DR: yes, it does.

In Nixpkgs, `modBuildPhase` seems to be used only in [`ncdns` package](https://github.com/NixOS/nixpkgs/blob/fe55cdc24e39612fcce58de21c6f5c1b0b1542f3/pkgs/servers/dns/ncdns/default.nix#L42-L53), where apparently it’s not an issue?

Anyway, the current implementation resulted in a completely unexpected (and incorrect, since this **is** a bug) behavior in a private package at $work. The workaround is not pretty but possible.

```nix
buildGoModule {
  # …
  overrideModAttrs =
    let
      modBuildPhase = ''
        runHook preBuild
        ${nixpkgs.lib.concatMapStrings (modRoot: ''
          pushd ${modRoot}
          go mod download
          popd
        '') [ "pkg" "sdk" ]}
        runHook postBuild
      '';
    in
    prev: { buildPhase = modBuildPhase; };
  # …
}
```

That’s part of the package that is building [Pulumi](https://github.com/pulumi/pulumi) from source. There are multiple `go.mod` files in the repository, *but not at the root*. It takes a noticeable amount of time to fetch dependencies and build executables in each module separately, so we are doing all work in a single derivation.

Current behavior puts the default `buildPhase` right after the `args.modBuildPhase`. The default build phase assumes that it can run `go mod download`, but it can’t — there is no module at the root, and it shouldn’t be doing that anyway since I’m providing a custom build phase.
