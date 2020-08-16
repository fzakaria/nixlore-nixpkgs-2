From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 09:35:29 +0000
Message-ID: <95569.rc471089835@nixpkgs.nixlore.dev>
In-Reply-To: <95569.patch.64062c91d869@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.patch.64062c91d869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r471089835
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim b/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim
> @@ -0,0 +1,102 @@
> [...]
> +    echo(jsonString)
> +else:
> +    # Unfortunately parsing JSON during compile-time is not supported.
> +    let wrapperDescription = parseJson(jsonString)
> +    let wrapper = to(wrapperDescription, Wrapper)
> +    processEnvironment(wrapper.environment)
> +    let argv = wrapper.original # convert target to cstring
> +    let argc = allocCStringArray(wrapper.flags)

flags don't work yet
