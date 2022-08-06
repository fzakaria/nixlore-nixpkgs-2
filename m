From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: fix build on darwin
Date: Sat, 06 Aug 2022 18:50:35 +0000
Message-ID: <185415.rc939561218@nixpkgs.nixlore.dev>
In-Reply-To: <185415.patch.058ff64f4d87@nixpkgs.nixlore.dev>
References: <185415@nixpkgs.nixlore.dev> <185415.patch.058ff64f4d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185415#discussion_r939561218
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -64,6 +64,10 @@ python3.pkgs.buildPythonApplication rec {
>      gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ cpio e2fsprogs file findutils gzip ]}")
>  
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +
> +    # Fixes testCLI0051virt_install_initrd_inject on Darwin: "cpio: root:root: invalid group"
> +    substituteInPlace virtinst/install/installerinject.py \
> +      --replace "'--owner=root:root'" "'--owner=0:0'"

Sounds like this patch should be sent upstream.
