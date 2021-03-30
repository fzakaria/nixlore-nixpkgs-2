From: "benpye" <benpye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 30 Mar 2021 06:04:06 +0000
Message-ID: <105026.rc603804420@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc588714500@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc588714500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r603804420
X-GitHub-Login: benpye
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

A related concern here I've discovered locally - some binaries, for example QEMU will require specific entitlements, in their case `com.apple.security.hypervisor`. I haven't looked at how entitlements are added to a binary, but if we don't want to use `codesign` it would be something `sigtool` needs to support. Ideally we would copy the entitlements from the broken signature.
