From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _389-ds-base: 1.3.9.1 -> 2.0.5
Date: Sat, 12 Jun 2021 17:21:41 +0000
Message-ID: <126641.rc650414748@nixpkgs.nixlore.dev>
In-Reply-To: <126641.patch.c97b3d8502b5@nixpkgs.nixlore.dev>
References: <126641@nixpkgs.nixlore.dev> <126641.patch.c97b3d8502b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126641#discussion_r650414748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
> @@ -1,32 +1,108 @@
> [...]
> +  ++ lib.optional enablePamPassthru pam;
> +
>    postPatch = ''
>      substituteInPlace Makefile.am \
>        --replace 's,@perlpath\@,$(perldir),g' 's,@perlpath\@,$(perldir) $(PERLPATH),g'
> +
> +    patchShebangs ./buildnum.py
> +    patchShebangs ./ldap/servers/slapd/mkDBErrStrs.py

```suggestion
    patchShebangs buildnum.py ldap/servers/slapd/mkDBErrStrs.py
```
