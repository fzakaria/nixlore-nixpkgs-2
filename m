From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 08 Mar 2021 03:38:49 +0000
Message-ID: <105026.rc589151765@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc588714500@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc588714500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r589151765
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/signing-utils/utils.sh b/pkgs/os-specific/darwin/signing-utils/utils.sh
> @@ -0,0 +1,43 @@
> [...]
> +    rmdir "$tmpdir"
> +}
> +
> +checkRequiresSignature() {
> +    local file=$1
> +    local rc=0
> +
> +    @sigtool@/bin/sigtool --file "$file" check-requires-signature || rc=$?

To add to reasons that we might want to stick to `codesign`:

* Build process might assume its presence and behavior (emacs)
* Build process might want to add entitlements (qemu)
