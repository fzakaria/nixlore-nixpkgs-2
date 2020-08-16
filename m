From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 09:57:21 +0000
Message-ID: <95569.rc471091938@nixpkgs.nixlore.dev>
In-Reply-To: <95569.rc471090965@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.rc471090965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r471091938
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim b/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim
> @@ -0,0 +1,102 @@
> [...]
> +import strutils
> +
> +# Wrapper type as used by the wrapper-generation code as well in the actual wrapper.
> +
> +type
> +    SetVar* = object
> +        variable*: string
> +        value*: string

Yes I want it to be an array, and also there should be a `separator` key as well, because some env vars use e.g `;` and not `:`. `:` should be the default though.

Am I correct to understand there's both `SetVar` and `environment.set`?
