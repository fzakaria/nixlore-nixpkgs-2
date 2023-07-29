From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Sat, 29 Jul 2023 18:00:09 +0000
Message-ID: <244159.c1656808127@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1656808127
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped into this issue today and my workaround was to build Docker with Go v.1.18 for reasons outlined in https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1656806031 and specifying `virtualization.docker.package` to use the overriden Docker.

```nix
docker.override {
  buildGoPackage = pkgs.buildGo118Package;
}
```
