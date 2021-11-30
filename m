From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Tue, 30 Nov 2021 10:27:24 +0000
Message-ID: <125948.rc759137480@nixpkgs.nixlore.dev>
In-Reply-To: <125948.rc758776826@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.rc758776826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r759137480
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -233,6 +236,25 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  emitKvmWarnings = ''
> +    #!${runtimeShell}
> +    WARNCOL='\033[1;35m'
> +    NEUTRALCOL='\033[0m'
> +    WARNING="''${WARNCOL}warning:''${NEUTRALCOL}"
> +    if [ ! -e /dev/kvm ]; then
> +      echo -e "''${WARNING} KVM is not installed - execution will be slow" >&2

I have updated the wording to include both the module not being loaded and KVM not being installed.
