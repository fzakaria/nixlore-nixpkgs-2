From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Wed, 20 Oct 2021 12:54:53 +0000
Message-ID: <140257.rc732745856@nixpkgs.nixlore.dev>
In-Reply-To: <140257.rc731241827@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.rc731241827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r732745856
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -0,0 +1,160 @@
> [...]
> +      # Remove some broken manpages.
> +      rm -rf $out/lib/openjdk/man/ja*
> +
> +      # Mirror some stuff in top-level.
> +      mkdir -p $out/share
> +      ln -s $out/lib/openjdk/include $out/include
> +      ln -s $out/lib/openjdk/man $out/share/man
> +      ln -s $out/lib/openjdk/lib/src.zip $out/lib/src.zip

If you don't set `JAVA_HOME`, java determines it correctly already:
```
$ java -XshowSettings:properties -version 2>&1 > /dev/null | grep 'java.home'
    java.home = /nix/store/krhlgdsmmcxqf4szq6z1m1wl2fsarx48-openjdk-17+35/lib/openjdk
```

I'm already using a version of this PR, and my IDE (idea-ultimate) correctly detected the new jdk installation. I never set `JAVA_HOME` because it shouldn't be set IMHO ;-)
That said, the src.zip symlink was there for e.g. jdk11:
```
dr-xr-xr-x  - root  1 Jan  1970 openjdk
lrwxrwxrwx 19 root  1 Jan  1970 src.zip -> openjdk/lib/src.zip
/nix/store/lvmz1yy4v20f0c7rg55bhfxwiaqfi2rj-openjdk-11.0.12+7/
```

To not break workflows that relied on that, I'd keep it like that.
