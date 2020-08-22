From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sat, 22 Aug 2020 09:45:27 +0000
Message-ID: <95569.rc475073282@nixpkgs.nixlore.dev>
In-Reply-To: <95569.rc475057241@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.rc475057241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r475073282
X-GitHub-Login: FRidh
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

Could you elaborate what you mean with generating Nim code here directly? It's important that a generated wrapper does what it should do, but that we can also still check how it was configured.
