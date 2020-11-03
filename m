From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Tue, 03 Nov 2020 19:52:15 +0000
Message-ID: <101142.rc516918394@nixpkgs.nixlore.dev>
In-Reply-To: <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev> <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#discussion_r516918394
X-GitHub-Login: symphorien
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

```suggestion
      patchelf "$file" || continue
```
