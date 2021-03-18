From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Thu, 18 Mar 2021 12:48:08 +0000
Message-ID: <116717.rc596834849@nixpkgs.nixlore.dev>
In-Reply-To: <116717.patch.5f84520f7d4c@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev> <116717.patch.5f84520f7d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#discussion_r596834849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/15.nix b/pkgs/development/compilers/openjdk/15.nix
> @@ -0,0 +1,158 @@
> [...]
> +      ln -s $out/lib/openjdk/man $out/share/man
> +      ln -s $out/lib/openjdk/lib/src.zip $out/lib/src.zip
> +
> +      # jni.h expects jni_md.h to be in the header search path.
> +      ln -s $out/include/linux/*_md.h $out/include/
> +
> +      # Remove crap from the installation.
> +      rm -rf $out/lib/openjdk/demo

```suggestion
      rm -r $out/lib/openjdk/demo
```
