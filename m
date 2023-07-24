From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Mon, 24 Jul 2023 12:30:25 +0000
Message-ID: <244159.c1647822109@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1647822109
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that this breakage is currently reproducible on nixos-23.05 but not nixos-unstable.

I'm testing with my nixos+flake setup that pulls docker from an `unstable` flake input as below.

```nix
virtualisation.docker = {
  enable = true;
  package = unstable.docker;
};
```

Results testing against relevant revisions:

#### OK: nixos-23.05 just before the staging merge containing "go_1_20: 1.20.5 -> 1.20.6"

```console
inputs.unstable = { url = "github:NixOS/nixpkgs?rev=c1bafcfd2009624867045bb2163b851dfcb549cb"; };

$ docker run alpine echo not broken
not broken
````

#### BROKEN: nixos-23.05 today

```console
inputs.unstable = { url = "github:NixOS/nixpkgs?rev=6da4bc6cb07cba1b8e53d139cbf1d2fb8061d967"; };

$ docker run alpine echo not broken
http: invalid Host header
```

#### OK: nixos-unstable today

```console
inputs.unstable = { url = "github:NixOS/nixpkgs?rev=12303c652b881435065a98729eb7278313041e49"; };

$ docker run alpine echo not broken
not broken
```
