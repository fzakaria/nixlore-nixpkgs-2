From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/fetchgit: fails with repository containing submodules when enabling `leaveGitDir` and `fetchSubmodules`
Date: Mon, 24 Jul 2023 14:52:21 +0000
Message-ID: <240797.c1648067052@nixpkgs.nixlore.dev>
In-Reply-To: <240797@nixpkgs.nixlore.dev>
References: <240797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240797#issuecomment-1648067052
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, there are only a few cases where both flags are used in nixpkgs. At least from searching with `rg -C5 fetchSubmodules | grep leaveDotGit | grep -v false`.

Only one I could find was `rippled`:

https://github.com/NixOS/nixpkgs/blob/ac1acba43b2f9db073943ff5ed883ce7e8a40a2c/pkgs/servers/rippled/default.nix#L32-L39

But for some reason it doesn't reproduce this issue.

I'm not sure we currently have a derivation in nixpkgs that reproduces this. I've been able to reproduce this easily with a derivation which uses this `src`:

```nix
stdenv.mkDerivation {
  name = "bedrock-viz";
  src = pkgs.fetchFromGitHub {
    owner = "bedrock-viz";
    repo = "bedrock-viz";
    rev = "6ea2724f7695452fcf4307bbf002ca456c293849";
    hash = "sha256-WsY5jAYl7LB3Sgppi9bE5Lqck5Z9g1o7fakurEUr+C4=";
    fetchSubmodules = true;
    deepClone = true;
    leaveDotGit = true;
  };
}
```
