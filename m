From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Sat, 07 Nov 2020 11:10:20 +0000
Message-ID: <101142.rc519166031@nixpkgs.nixlore.dev>
In-Reply-To: <101142.rc516918394@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev> <101142.rc516918394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#discussion_r519166031
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -215,8 +217,24 @@ autoPatchelf() {
>            # Skip if the executable is statically linked.
>            [ -n "$(echo "$segmentHeaders" | grep "^ *INTERP\\>")" ] || continue
>        fi
> +      # Jump file if patchelf is unable to parse it
> +      # Some programs contain binary blobs for testing,
> +      # which are identified as ELF but fail to be parsed by patchelf
> +      patchelf $file || continue

fixed via 05fa0f1a2ec5ad455e16a72bdb304f7c0e098b76
