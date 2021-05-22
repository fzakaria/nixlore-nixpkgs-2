From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.4 -> 1.16.5
Date: Sat, 22 May 2021 11:09:18 +0000
Message-ID: <123993.rc637390019@nixpkgs.nixlore.dev>
In-Reply-To: <123993.patch.affda4029fdc@nixpkgs.nixlore.dev>
References: <123993@nixpkgs.nixlore.dev> <123993.patch.affda4029fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123993#discussion_r637390019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -60,6 +62,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    enableParallelBuilding = true;
> +  nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ augeas dnsutils c-ares curl cyrus_sasl ding-libs libnl libunistring nss
>                    samba nfs-utils doxygen python python3 popt
>                    talloc tdb tevent pkg-config ldb pam openldap pcre libkrb5

```suggestion
  nativeBuildInputs = [ autoreconfHook doxygen pkg-config ];
  buildInputs = [ augeas dnsutils c-ares curl cyrus_sasl ding-libs libnl libunistring nss
                  samba nfs-utils python python3 popt
                  talloc tdb tevent ldb pam openldap pcre libkrb5
```
