From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Thu, 25 Nov 2021 00:12:10 +0000
Message-ID: <125948.rc756491312@nixpkgs.nixlore.dev>
In-Reply-To: <125948.rc755327072@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.rc755327072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r756491312
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -35,6 +35,21 @@ let
>    audio = lib.optionalString alsaSupport "alsa,"
>      + lib.optionalString pulseSupport "pa,"
>      + lib.optionalString sdlSupport "sdl,";
> +  emit-kvm-warnings = writeShellScriptBin "emit-kvm-warnings" ''
> +    WARNCOL='\033[0m'
> +    NEUTRALCOL='\033[0m'

Thanks, I don't know how that had happened. d033935ab6fd850160e31a1db822486f39650210
