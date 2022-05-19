From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 03:22:59 +0000
Message-ID: <161098.rc876561060@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873620145@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873620145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876561060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -217,6 +251,7 @@ let
>      downloadPage = str;
>      changelog = either (listOf str) str;
>      license = either (listOf lib.types.attrs) (either lib.types.attrs str);
> +    sourceProvenance = either (listOf lib.types.attrs) (either lib.types.attrs str);

> If we want to start diverging from the licenses design

I wouldn't worry about that.  Due to a bug in `types.nix`, the line that you copied here wasn't actually doing any checking at all!

https://github.com/NixOS/nixpkgs/pull/173568
