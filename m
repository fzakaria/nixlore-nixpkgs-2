From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: create sage team
Date: Wed, 18 Nov 2020 02:23:33 +0000
Message-ID: <104083.rc525658988@nixpkgs.nixlore.dev>
In-Reply-To: <104083.patch.ff8338343b3f@nixpkgs.nixlore.dev>
References: <104083@nixpkgs.nixlore.dev> <104083.patch.ff8338343b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104083#discussion_r525658988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glpk/default.nix b/pkgs/development/libraries/glpk/default.nix
> @@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.gnu.org/software/glpk/";
>      license = stdenv.lib.licenses.gpl3Plus;
>  
> -    maintainers = with stdenv.lib.maintainers; [ bjg timokau ];
> +    maintainers = with lib.maintainers; [ bjg ] ++ teams.sage.members;

```
  meta = with stdenv.lib; {
    description = "The GNU Linear Programming Kit";
    longDescription =
      '' The GNU Linear Programming Kit is intended for solving large
         scale linear programming problems by means of the revised
         simplex method.  It is a set of routines written in the ANSI C
         programming language and organized in the form of a library.
      '';
    homepage = "https://www.gnu.org/software/glpk/";
    license = stdenv.lib.licenses.gpl3Plus;
    maintainers = with maintainers; [ bjg ] ++ teams.sage.members;
    platforms = platforms.all;
  };
```

I think this fixes the current eval error. Also the change in line two where you added lib can be reverted with this.
