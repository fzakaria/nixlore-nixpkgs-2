From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: improve default settings
Date: Sun, 03 Oct 2021 18:51:42 +0000
Message-ID: <139988.rc720870910@nixpkgs.nixlore.dev>
In-Reply-To: <139988.rc720806713@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev> <139988.rc720806713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988#discussion_r720870910
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -111,7 +112,7 @@ in
>      environment.systemPackages = [ pkgs.less ];
>  
>      environment.variables = {
> -      LESSKEY_SYSTEM = toString lessKey;
> +      LESSKEYIN_SYSTEM = toString lessKey;

Good call, wrapProgram has a [--set-default](https://github.com/jerith666/nixpkgs/blob/d4421b66754147e34e6167265d3548d3a74fa2a4/pkgs/build-support/setup-hooks/make-wrapper.sh#L18-L19)
option so that the env var can still be overwritten.
