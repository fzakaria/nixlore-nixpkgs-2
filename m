From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenJDK: init 19.0.1
Date: Tue, 08 Nov 2022 22:44:18 +0000
Message-ID: <199802.rc1017192648@nixpkgs.nixlore.dev>
In-Reply-To: <199802.rc1014772459@nixpkgs.nixlore.dev>
References: <199802@nixpkgs.nixlore.dev> <199802.rc1014772459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199802#discussion_r1017192648
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/19.nix b/pkgs/development/compilers/openjdk/openjfx/19.nix
> @@ -0,0 +1,123 @@
> [...]
> +  };
> +
> +in makePackage {
> +  pname = "openjfx-modular-sdk";
> +
> +  gradleProperties = ''
> +    COMPILE_MEDIA = true
> +    COMPILE_WEBKIT = false

Hm ... I _don't_ understand still!  :)  The page you linked to says these libraries are necessary for running tests.  I don't understand how the decision of whether or not to run the tests impacts whether `libjfxwebkit.so` is produced by the build or not, though.

This definitely feels like a discussion that's better had over in #162064, though.
