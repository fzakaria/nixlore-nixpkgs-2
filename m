From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Tue, 23 Nov 2021 16:49:09 +0000
Message-ID: <125948.rc755326810@nixpkgs.nixlore.dev>
In-Reply-To: <125948.patch.571827654210@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.patch.571827654210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r755326810
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -35,6 +35,21 @@ let
> [...]
> +  emit-kvm-warnings = writeShellScriptBin "emit-kvm-warnings" ''
> +    WARNCOL='\033[0m'
> +    NEUTRALCOL='\033[0m'
> +    WARNING="''${WARNCOL}warning:''${NEUTRALCOL}"
> +    if [ ! -e /dev/kvm ]; then
> +      echo -e "''${WARNING} KVM is not installed - execution will be slow"
> +      echo "Consider installing KVM for hardware-accelerated execution."
> +    elif [ ! -r /dev/kvm ] || [ ! -w /dev/kvm ]; then

Nitpick: no need for two invocations of `[` here.

```suggestion
    elif [ ! -r /dev/kvm -o ! -w /dev/kvm ]; then
```
