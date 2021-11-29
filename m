From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Mon, 29 Nov 2021 22:13:57 +0000
Message-ID: <125948.rc758776826@nixpkgs.nixlore.dev>
In-Reply-To: <125948.patch.571827654210@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.patch.571827654210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r758776826
X-GitHub-Login: alyssais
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

This should be "loaded" or "available", not "installed", because the presence of KVM can be changed at runtime by inserting or removing the module.
