From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Mon, 04 Oct 2021 09:41:42 +0000
Message-ID: <140364.rc721202732@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r721202732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    # jni.h expects jni_md.h to be in the header search path.
> +    ln -s $out/include/linux/*_md.h $out/include/
> +
> +    rm -rf $out/demo
> +
> +    # Remove some broken manpages.
> +    rm -rf $out/man/ja*

```suggestion
    rm -r $out/demo

    # Remove some broken manpages.
    rm -r $out/man/ja*
```
