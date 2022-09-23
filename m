From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: resolve locale-setting error
Date: Fri, 23 Sep 2022 16:57:32 +0000
Message-ID: <185123.rc978879552@nixpkgs.nixlore.dev>
In-Reply-To: <185123.patch.3e8d37a88315@nixpkgs.nixlore.dev>
References: <185123@nixpkgs.nixlore.dev> <185123.patch.3e8d37a88315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185123#discussion_r978879552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -114,7 +115,8 @@ stdenv.mkDerivation rec{
>    CXXFLAGS = [ "-DV8_COMPRESS_POINTERS=1" "-DV8_31BIT_SMIS_ON_64BIT_ARCH=1" ];
>  
>    postFixup = ''
> -    wrapProgram $out/bin/mysqlsh --set PYTHONPATH "${pythonPath}"
> +    wrapProgram $out/bin/mysqlsh --set PYTHONPATH "${pythonPath}" \

```suggestion
    wrapProgram $out/bin/mysqlsh \
      --set PYTHONPATH "${pythonPath}" \
```
