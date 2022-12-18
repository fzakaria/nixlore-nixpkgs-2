From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sun, 18 Dec 2022 10:58:04 +0000
Message-ID: <197613.rc1051576482@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1051573779@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1051573779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1051576482
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -14,18 +24,58 @@ buildGoModule rec {
> [...]
> -  doCheck = false;
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/site/yarn.lock";
> +    hash = "sha256-xWHLllnJOivjxS56Hp9QhV7oNQhW6TROrzIN1B77eKE=";
> +  };
> +in
> +buildGoModule rec {
> +  inherit pname version src;

this will work, and if the final reviewer signs off, fine by me; but I am expecting they will want something like:
```nix
buildGoModule rec {
  pname = "coder";
  version = "0.13.3";

  src = fetchFromGitHub {
    owner = pname;
    repo = pname;
    rev = "v${version}";
    hash = "sha256-26RvDJ890MclDB4rtYQ7CcB3NQRXC7sI2cXd689Eq6E=";
  };

  offlineCache = fetchYarnDeps {
    yarnLock = src + "/site/yarn.lock";
    hash = "sha256-xWHLllnJOivjxS56Hp9QhV7oNQhW6TROrzIN1B77eKE=";
  };

  # ... 
}
```
