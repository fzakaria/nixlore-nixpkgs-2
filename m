From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 08 Mar 2021 11:01:44 +0000
Message-ID: <105026.rc589339204@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc588714500@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc588714500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r589339204
X-GitHub-Login: thefloweringash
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

> we _could_ work around the problem by extracting the thin library from the universal library

Now that I check your PR, I see that's exactly what you did. Sorry for the overexplain.

I've added a branch supporting signatures on universal binaries and I'm building your gcc PR to test.
