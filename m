From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/machine-info: init
Date: Tue, 26 Sep 2023 09:49:09 +0000
Message-ID: <253451.rc1336945932@nixpkgs.nixlore.dev>
In-Reply-To: <253451.rc1328104262@nixpkgs.nixlore.dev>
References: <253451@nixpkgs.nixlore.dev> <253451.rc1328104262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253451#discussion_r1336945932
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/machine-info.nix b/nixos/modules/misc/machine-info.nix
> @@ -0,0 +1,83 @@
> [...]
> +  mkVarOption = description: lib.mkOption {
> +    type = lib.types.nullOr lib.types.singleLineStr;
> +    default = null;
> +    description = lib.mdDoc description;
> +  };
> +in
> +{
> +  options.environment.machineInfo = {

I think `systemd.machineInfo` is sufficient. The `etc` seems redundant here.
Btw. `os-release` is already auto generated.
