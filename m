From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: extraPostFetch -> postFetch && tests
Date: Sun, 22 May 2022 13:59:30 +0000
Message-ID: <173430.rc878866377@nixpkgs.nixlore.dev>
In-Reply-To: <173430.patch.5a6a31e54dda@nixpkgs.nixlore.dev>
References: <173430@nixpkgs.nixlore.dev> <173430.patch.5a6a31e54dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173430#discussion_r878866377
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -60,11 +63,14 @@ in {
>        mv "$unpackDir" "$out"
>      '')
>      + ''
> +      ${postFetch}
> +    '' + ''

Oh, nice. Simpler than I thought this would have to be.
