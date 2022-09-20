From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coding-conventions.chapter.md: update to account for #89885
Date: Tue, 20 Sep 2022 08:31:37 +0000
Message-ID: <191378.rc975047796@nixpkgs.nixlore.dev>
In-Reply-To: <191378.rc972718223@nixpkgs.nixlore.dev>
References: <191378@nixpkgs.nixlore.dev> <191378.rc972718223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191378#discussion_r975047796
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -500,7 +495,7 @@ Let's say Man-in-the-Middle (MITM) sits close to your network. Then instead of f
>  
>  - `https://` URLs are secure in methods 1, 2, 3;
>  
> -- `https://` URLs are not secure in method 5. When obtaining hashes with fake hash method, TLS checks are disabled. So refetch source hash from several different networks to exclude MITM scenario. Alternatively, use fake hash method to make Nix error, but instead of extracting hash from error, extract `https://` URL and prefetch it with method 1.
> +- `https://` URLs are secure in method 5 *if* you use `""`, `lib.fakeHash`, `lib.fakeSha256`, or `lib.fakeSha512`.  If you use any other hash, `fetchurl` will pass `--insecure` to `curl` in order to be robust in the face of TLS certificate expiration and to allow fetching over protocols like HTTP which do not incur the overhead of TLS.

> Does the shorter wording still reflect what you wanted to say?

~~Yes, except for the assumption that this only affects HTTP (I referenced HTTP as an example).  I'll apply this and push another commit.~~ Edit: nevermind; the text is part of an https-specific example.
