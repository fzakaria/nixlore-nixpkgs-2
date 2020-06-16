From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tpm2-abrmd: 2.2.0 -> 2.3.2
Date: Tue, 16 Jun 2020 11:55:11 +0000
Message-ID: <90599.rc440792668@nixpkgs.nixlore.dev>
In-Reply-To: <90599.rc440789898@nixpkgs.nixlore.dev>
References: <90599@nixpkgs.nixlore.dev> <90599.rc440789898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90599#discussion_r440792668
X-GitHub-Login: lschuermann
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

Usually you wouldn't _need_ a VM as there is the IBM TPM simulator, though the tests of the `abrmd` assume a full system, not a limited build environment as forced by Nix. With enough hacks we could probably get this up and running, then again a full VM could do an integration test of the _entire_ stack. In case I find myself with a bit of time on my hands, I can try to figure this out.
