From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: add udev rules
Date: Fri, 19 Feb 2021 13:09:22 +0000
Message-ID: <113682.rc579172452@nixpkgs.nixlore.dev>
In-Reply-To: <113682.patch.5c51cf355940@nixpkgs.nixlore.dev>
References: <113682@nixpkgs.nixlore.dev> <113682.patch.5c51cf355940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113682#discussion_r579172452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nxpmicro-mfgtools/default.nix b/pkgs/development/tools/misc/nxpmicro-mfgtools/default.nix
> @@ -25,6 +25,13 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = "echo ${version} > .tarball-version";
>  
> +  installPhase = ''
> +    make install
> +    $out/bin/uuu -udev >99-uuu.rules 2>stderr.txt # rules printed by this invocation are static, they come from hardcoded configs in libuuu/config.cpp:48
> +    rules_file="$(cat stderr.txt|grep '1: put above udev run into'|sed 's|^.*/||')"
> +    install -D $rules_file "$out/lib/udev/rules.d/$rules_file"
> +  '';

```suggestion
  postInstall = ''
    $out/bin/uuu -udev >99-uuu.rules 2>stderr.txt # rules printed by this invocation are static, they come from hardcoded configs in libuuu/config.cpp:48
    rules_file="$(cat stderr.txt|grep '1: put above udev run into'|sed 's|^.*/||')"
    install -D $rules_file "$out/lib/udev/rules.d/$rules_file"
  '';
```
