From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Sun, 13 Feb 2022 23:43:07 +0000
Message-ID: <159099.rc805434018@nixpkgs.nixlore.dev>
In-Reply-To: <159099.rc805208999@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.rc805208999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r805434018
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -108,7 +108,8 @@ let
>        libjpeg_turbo
>        numpy
>        pkgs.flatbuffers
> -      pkgs.protobuf
> +      # See https://github.com/google/jax/issues/9534.
> +      pkgs.protobuf3_12

> is this still problematic if A.so links against protobuf1 and B.so links against protobuf2?

In general - "it depends" :-) I'm by no means an expert in this topic, but IIUC depending on whether you use dynamic loading via `dlopen` [with some fancy flags](https://stackoverflow.com/questions/36545396/dlopen-doesnt-respect-rtld-local), play with [symbols visibility](https://stackoverflow.com/questions/435352/limiting-visibility-of-symbols-when-linking-shared-libraries) and / or use [symbols versioning](https://man7.org/conf/lca2006/shared_libraries/slide19a.html), use different [SONAME](https://en.wikipedia.org/wiki/Soname), etc - you can get all sorts of interesting combinations and results.

Speaking of our particular case: `protobuf` [does seem to use SONAME for versioning](https://github.com/protocolbuffers/protobuf/blob/master/src/Makefile.am#L21), so different dynamic libraries versions will get different library names and will be loaded separately. It also uses [visibility control](https://github.com/protocolbuffers/protobuf/blob/master/src/google/protobuf/port_def.inc#L437) so, in principle, it should export only its APIs (= reducing the surface for symbols conflicts). OTOH it doesn't look like there's any symbols versioning policy, so I'd still expect the conflicts of symbols are possible when two different versions of the library are loaded. I'm not 100% sure if the errors [like this](https://stackoverflow.com/questions/56801994/how-to-use-shared-library-with-two-different-versions-indirectly-in-my-project) are related to symbols conflicts or smth else, though - needs deeper investigation.

... I guess that's a long and convoluted way of saying "I still don't know whether it will work" :-) Simple test case of importing two different Python extensions linked with different protobuf shared libraries versions "works" (= doesn't crash), but I also haven't tried doing anything meaningful there.

I guess that if patching the code or switching to static linking is not an option, you can try going ahead and using your current PR "as is" and see if it causes any issues in practice?
