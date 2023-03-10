From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make it easier to integrate external derivations in nixpkgs
Date: Fri, 10 Mar 2023 18:58:35 +0000
Message-ID: <217679.c1464256518@nixpkgs.nixlore.dev>
In-Reply-To: <217679@nixpkgs.nixlore.dev>
References: <217679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217679#issuecomment-1464256518
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback @alyssais and @infinisil. I'm answering you to https://github.com/NixOS/nixpkgs/pull/218834 here, trying to keep the conversation in one place. 

I created a new PR: https://github.com/NixOS/nixpkgs/pull/220530 exploring the option of committing the nix expression to Nixpkgs, and consume it on an upstream project. As an example, I created this project: https://github.com/jlesquembre/simple-flake (main branch)

The main idea is to add a json file (`info.json` in this example) and a new helper function `srcFromJson`. A derivation must accept 2 new arguments: 

```nix
{
 srcFromJSON
, projectInfo ? srcFromJSON ./info.json
}:
stdenv.mkDerivation {
  pname = "simple";
  inherit (projectInfo) src version;
}
``` 

`info.json` looks like this:
```json
{
  "fetcher": "fetchFromGitHub",
  "fetcherArgs": {
    "hash": "sha256-x9BrU5hj6HsnRudt7a7qEJOTX2WU1UdAxiPK40NLvew=",
    "owner": "jlesquembre",
    "repo": "simple-flake",
    "rev": "v1.0"
  },
  "version": "1.0"
}
```

`srcFromJson` function is calling the "*fetcher*" function with "*fetcherArgs*". 

That way, it's easier to override the src value upstream, eg:

```nix
packages.default = pkgs.callPackage "${nixpkgs}/pkgs/applications/misc/simple-pkg/default.nix" {
  projectInfo = {
    src = ./.;
    version = "DEV";
  };
};
```

On top of that, a nice side effect of extracting the src data to a json file is that it makes easier to consume and manipulate that data by external programs.


I left the `nixpkgsUpdater` helper function, but with this new approach it's optional. It could be moved to a different PR.
