From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: fix build
Date: Tue, 15 Nov 2022 01:30:01 +0000
Message-ID: <201253.rc1022226186@nixpkgs.nixlore.dev>
In-Reply-To: <201253.patch.9f52572d09a9@nixpkgs.nixlore.dev>
References: <201253@nixpkgs.nixlore.dev> <201253.patch.9f52572d09a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201253#discussion_r1022226186
X-GitHub-Login: NickCao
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

Can't we use `pythonRelaxDepsHook`, it is more robust is less error-prone.
