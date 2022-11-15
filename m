From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: fix build
Date: Tue, 15 Nov 2022 12:57:32 +0000
Message-ID: <201253.rc1022756159@nixpkgs.nixlore.dev>
In-Reply-To: <201253.rc1022226186@nixpkgs.nixlore.dev>
References: <201253@nixpkgs.nixlore.dev> <201253.rc1022226186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201253#discussion_r1022756159
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -33,6 +33,11 @@ in python.pkgs.buildPythonPackage rec {
> 
>    patches = [ ./0001-Re-add-entrypoint.patch ];
> 
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "asyncpg>=0.20,<0.27" "asyncpg>=0.20"
> +  '';

Nope, it doesn't work: https://gist.github.com/azahi/27bda72429393ee5a139b776be8ba777
I did
```nix
nativeBuildInputs = [ python.pkgs.pythonRelaxDepsHook ];
pythonRelaxDeps = [ "asyncpg" ];
```
