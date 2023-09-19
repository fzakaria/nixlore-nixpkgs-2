From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/machine-info: init
Date: Tue, 19 Sep 2023 10:24:48 +0000
Message-ID: <253451.rc1329906117@nixpkgs.nixlore.dev>
In-Reply-To: <253451.rc1328104262@nixpkgs.nixlore.dev>
References: <253451@nixpkgs.nixlore.dev> <253451.rc1328104262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253451#discussion_r1329906117
X-GitHub-Login: tie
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

`systemd.etc.machineInfo` seems appropriate since it goes to `etc`, and there are also files like [os-release] that we may want to add in the future.

[os-release]: https://www.freedesktop.org/software/systemd/man/os-release.html
