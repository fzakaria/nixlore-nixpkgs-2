From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tpm2-abrmd: 2.2.0 -> 2.3.2
Date: Tue, 16 Jun 2020 11:50:03 +0000
Message-ID: <90599.rc440789898@nixpkgs.nixlore.dev>
In-Reply-To: <90599.patch.aaf8b2bba8ab@nixpkgs.nixlore.dev>
References: <90599@nixpkgs.nixlore.dev> <90599.patch.aaf8b2bba8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90599#discussion_r440789898
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tpm2-abrmd/default.nix b/pkgs/tools/security/tpm2-abrmd/default.nix
> @@ -1,24 +1,36 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig makeWrapper ];
>    buildInputs = [
>      tpm2-tss glib which dbus cmocka
>    ];
>  
> +  enableParallelBuilding = true;
> +
>    # Unit tests are currently broken as the check phase attempts to start a dbus daemon etc.

Out of scope for you, probably, but it would be *really* cool to have a NixOS test that starts a VM with emulated TPM and tests everything through.
