From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers: add writeRust and deduplicate binary stripping
Date: Tue, 12 Jan 2021 13:11:44 +0000
Message-ID: <109050.rc555758756@nixpkgs.nixlore.dev>
In-Reply-To: <109050.rc555714584@nixpkgs.nixlore.dev>
References: <109050@nixpkgs.nixlore.dev> <109050.rc555714584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109050#discussion_r555758756
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -76,6 +76,8 @@ rec {
>        contentPath = content;
>      }) ''
>        ${compileScript}
> +      ${lib.optionalString strip
> +         "${pkgs.binutils-unwrapped}/bin/strip --strip-unneeded $out"}

I prefer explicit qualification, if you insist I will change it though.
(also one day we might actually deprecate `with` in its current form, because it prevents a proper type system for the nix language, but I have to agree that's too far off to really matter atm)
