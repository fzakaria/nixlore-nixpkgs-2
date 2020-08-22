From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sat, 22 Aug 2020 18:05:44 +0000
Message-ID: <95569.rc475115557@nixpkgs.nixlore.dev>
In-Reply-To: <95569.rc475057241@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.rc475057241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r475115557
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim b/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim
> @@ -0,0 +1,102 @@
> [...]
> +        item.modifyEnv()
> +
> +
> +if existsEnv("NIX_DEBUG_WRAPPER"):
> +    echo(jsonString)
> +else:
> +    # Unfortunately parsing JSON during compile-time is not supported.
> +    let wrapperDescription = parseJson(jsonString)

I mean generating a `const` Nim tuple of arrays rather than JSON. I was just thinking that the wrapper shouldn't neeed to do much heap allocation.
