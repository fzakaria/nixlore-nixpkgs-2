From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 455.45.01 -> 460.27.04
Date: Thu, 17 Dec 2020 22:05:04 +0000
Message-ID: <106999.rc545433286@nixpkgs.nixlore.dev>
In-Reply-To: <106999.rc545240286@nixpkgs.nixlore.dev>
References: <106999@nixpkgs.nixlore.dev> <106999.rc545240286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106999#discussion_r545433286
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -22,10 +22,10 @@ rec {
>    # Policy: use the highest stable version as the default (on our master).
>    stable = if stdenv.hostPlatform.system == "x86_64-linux"
>      then generic {
> -      version = "455.45.01";
> -      sha256_64bit = "6tyMfggvZVQPp/aiSdgwn7VG/mIGb0lUcnAdyMEDoVM=";
> -      settingsSha256 = "70ABqnO/heCp/5IztpU0Lo7eZd4n4wUoTlp1xIQ3aCc=";
> -      persistencedSha256 = "36sM+djZvm77Gle7dcZ5tppgzQkD4IA0FJgCGsdZRI8=";
> +      version = "460.27.04";

Sorry for that. It does not matter to me, I prefer the latest drivers, but I think it might lead to unexpected behavior with cuda.
 A few lines down you can replace
```
beta = stable;
```
with the beta build
```
beta = generic {
      version = "460.27.04";
      ....
}
```
then setting `services.xserver.videoDrivers = [ "nvidiaBeta" ];`

Also note  https://github.com/NixOS/nixpkgs/pull/99323 which would allow us to select driver package versions directly.
