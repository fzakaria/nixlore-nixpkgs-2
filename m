From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPluginsUpdater doesn't work outside nixpkgs
Date: Tue, 10 Oct 2023 16:21:28 +0000
Message-ID: <260227.c1755786539@nixpkgs.nixlore.dev>
In-Reply-To: <260227@nixpkgs.nixlore.dev>
References: <260227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260227#issuecomment-1755786539
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talking about documentation and UX, docs say that to reference the generated plugins we can do this:

```nix
myVimPlugins = pkgs.vimPlugins.extend (
  (pkgs.callPackage ./generated.nix {})
);
```

but it will fail, we have to pass a reference to `buildVimPlugin` and `buildNeovimPlugin`, it's more like this:

```nix
myVimPlugins = pkgs.vimPlugins.extend (
  (pkgs.callPackage ./generated.nix {
      inherit (pkgs.vimUtils) buildVimPlugin;
      inherit (pkgs.neovimUtils) buildNeovimPlugin;
  })
);
```
