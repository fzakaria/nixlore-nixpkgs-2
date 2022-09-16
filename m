From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coding-conventions.chapter.md: update to account for #89885
Date: Fri, 16 Sep 2022 07:43:15 +0000
Message-ID: <191378.rc972711859@nixpkgs.nixlore.dev>
In-Reply-To: <191378.patch.7bbd994a07fc@nixpkgs.nixlore.dev>
References: <191378@nixpkgs.nixlore.dev> <191378.patch.7bbd994a07fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191378#discussion_r972711859
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -480,15 +480,10 @@ Preferred source hash type is sha256. There are several ways to get it.
>  
>  4. Extracting hash from local source tarball can be done with `sha256sum`. Use `nix-prefetch-url file:///path/to/tarball` if you want base32 hash.
>  
> -5. Fake hash: set fake hash in package expression, perform build and extract correct hash from error Nix prints.
> -
> -    For package updates it is enough to change one symbol to make hash fake. For new packages, you can use `lib.fakeSha256`, `lib.fakeSha512` or any other fake hash.
> +5. Fake hash: set the hash to `""`, `lib.fakeHash`, `lib.fakeSha256`, or `lib.fakeSha512` in the package expression, perform build and extract correct hash from error Nix prints.  You must use one of these four fake hashes and not some randomly-chosen hash; see below for the reason.

Please do not refer to "below" or "above" in web documents. The document may change structure, and the verbal reference will be left dangling if change authors don't adapt it manually. People make mistakes, let's avoid opportunities for mistakes.

Lists of code tokens are easier to read as actual lists.

I think it was good to have a warning there, it just should be part of the list item.

```suggestion
5. Fake hash: set the hash to one of

   - `""`
   - `lib.fakeHash`
   - `lib.fakeSha256`
   - `lib.fakeSha512`
   
   in the package expression, attempt build and extract correct hash from error messages.

   :::{.warning}
   You must use one of these four fake hashes and not some arbitrarily-chosen hash.
   
   See [](#sec-source-hashes-security).
   :::
```
