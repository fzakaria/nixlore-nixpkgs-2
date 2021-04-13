From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sublime text 4
Date: Tue, 13 Apr 2021 17:47:18 +0000
Message-ID: <119351.rc612656738@nixpkgs.nixlore.dev>
In-Reply-To: <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev> <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351#discussion_r612656738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,159 @@
> [...]
> +        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
> +        --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects} \
> +        --set LOCALE_ARCHIVE "${glibcLocales.out}/lib/locale/locale-archive" \
> +        "''${gappsWrapperArgs[@]}"
> +
> +      # Without this, plugin_host crashes, even though it has the rpath
> +      for host in $out/plugin_host-{3.3,3.8}; do
> +          wrapProgram $host --prefix LD_PRELOAD : ${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}/libgcc_s.so.1:${openssl.out}/lib/libssl.so:${bzip2.out}/lib/libbz2.so

```suggestion
          wrapProgram $host --prefix LD_PRELOAD : ${stdenv.cc.cc.lib}/lib${lib.optionalString stdenv.is64bit "64"}/libgcc_s.so.1:${openssl.out}/lib/libssl.so:${bzip2.out}/lib/libbz2.so
```
