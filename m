From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Mon, 01 Aug 2022 21:47:51 +0000
Message-ID: <179963.rc934944857@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc926777052@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc926777052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r934944857
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -51,49 +51,32 @@ let
> [...]
> -      rm -rf $out/bin/linux-armhf
> -      rm -rf $out/bin/linux-musl*
> +    cp -r . $out
>  
> -      for f in $(find $out/bin -type f -executable); do
> -        wrapProgram $f --set JAVA_HOME "${jdk.home}"
> -      done
> +    for f in $(find $out/bin $out/.install4j -type f -executable); do

@SuperSandro2000 nope, and releative paths are hardcoded:
```sh
√ nixpkgs % ls -la /nix/store/kmn9s77swl907mhkbdch2ysxijprl6aa-jprofiler-13.0.2/
total 72
dr-xr-xr-x    15 root  wheel     480 Jan  1  1970 .
drwxrwxr-t  2297 root  nixbld  73504 Aug  1 23:46 ..
dr-xr-xr-x    48 root  wheel    1536 Jan  1  1970 .install4j
dr-xr-xr-x     3 root  wheel      96 Jan  1  1970 Applications
-r--r--r--     1 root  wheel    2301 Jan  1  1970 README.html
dr-xr-xr-x    12 root  wheel     384 Jan  1  1970 api
dr-xr-xr-x    30 root  wheel     960 Jan  1  1970 bin
dr-xr-xr-x     5 root  wheel     160 Jan  1  1970 config
dr-xr-xr-x     7 root  wheel     224 Jan  1  1970 demo
dr-xr-xr-x     8 root  wheel     256 Jan  1  1970 integrations
dr-xr-xr-x    60 root  wheel    1920 Jan  1  1970 lib
-r--r--r--     1 root  wheel   12615 Jan  1  1970 license.html
-r--r--r--     1 root  wheel   11414 Jan  1  1970 license.txt
-r--r--r--     1 root  wheel      24 Jan  1  1970 release
dr-xr-xr-x     4 root  wheel     128 Jan  1  1970 share
√ nixpkgs %  
```
