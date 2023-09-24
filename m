From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: 0.2.7 -> 0.2.8
Date: Sun, 24 Sep 2023 12:21:46 +0000
Message-ID: <257020.c1732558734@nixpkgs.nixlore.dev>
In-Reply-To: <257020@nixpkgs.nixlore.dev>
References: <257020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257020#issuecomment-1732558734
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds on darwin with this patch:
>
> ```diff
> --- a/tools/srp_shared.c
> +++ b/tools/srp_shared.c
> @@ -173,7 +173,11 @@ void user_verifier_lookup(char * username,
>  	if (stat(srpfile, &buf) != 0)
>  		return;
>  
> +#if defined(__APPLE__)
> +	*generation = (buf.st_mtimespec.tv_sec << 32) | buf.st_mtimespec.tv_nsec;
> +#else
>  	*generation = (buf.st_mtim.tv_sec << 32) | buf.st_mtim.tv_nsec;
> +#endif
>  #endif
>  
>  	if (!lookup_data || !hashversion)
> ```
Would you like to upstream it? There was an [upstream patch for Windows](https://code.videolan.org/rist/librist/-/commit/54a404c1f33c6f10ba623a940b8626b16cf8e1ca.patch), but none for macOS AFAIK.
