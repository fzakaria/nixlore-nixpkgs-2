From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tpm2-abrmd: 2.2.0 -> 2.3.2
Date: Tue, 16 Jun 2020 11:46:11 +0000
Message-ID: <90599.rc440787988@nixpkgs.nixlore.dev>
In-Reply-To: <90599.patch.aaf8b2bba8ab@nixpkgs.nixlore.dev>
References: <90599@nixpkgs.nixlore.dev> <90599.patch.aaf8b2bba8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90599#discussion_r440787988
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tpm2-abrmd/default.nix b/pkgs/tools/security/tpm2-abrmd/default.nix
> @@ -1,24 +1,36 @@
> [...]
> -    sha256 = "1lbfhyyh9k54r8s1h8ca2czxv4hg0yq984kdh3vqh3990aca0x9a";
> +    sha256 = "040d01pdzkj0nc1c0vsf6gfqf28cgil03ix8dasijvhiha4c20nz";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ pkgconfig makeWrapper ];
>    buildInputs = [
>      tpm2-tss glib which dbus cmocka

Some derivation improvements :)

Is which required at runtime? If only at build-time, please put it in `nativeBuildInputs` or in `checkInput` if it's only needed for testing.

```suggestion
    tpm2-tss glib which
  ];
  
  checkInputs = [
    dbus cmocka
```
