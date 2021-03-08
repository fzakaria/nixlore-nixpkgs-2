From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 08 Mar 2021 07:39:56 +0000
Message-ID: <105026.rc589221291@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc588714500@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc588714500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r589221291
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

It would be nice to use upstream `codesign` instead of using [my reimplementation](https://github.com/thefloweringash/sigtool), but packaging the open source release is remarkably difficult. It was briefly in nixpkgs but reverted and the commit message isn't clear on why, some context at #38865 and #37838.

I had hoped that I could ignore universal binaries since nixpkgs only builds for a single architecture at a time. Since this universal binary only has a single architecture we _could_ work around the problem by extracting the thin library from the universal library. I'll see how difficult it is to add signatures universal binaries.
