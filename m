From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 23:24:30 +0000
Message-ID: <107348.rc547554643@nixpkgs.nixlore.dev>
In-Reply-To: <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547554643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pkg-config
> +    check
> +    gpgme
> +    openssl
> +    json_c
> +    libsmartcols
> +    libyaml
> +    libmodulemd

These should be regular `buildInputs` – `nativeBuildInputs` are programs that need to run on the _build_ system, `buildInputs` are for the _host_ system (when cross-compiling, http://gcc.gnu.org/onlinedocs/gccint/Configure-Terms.html).
