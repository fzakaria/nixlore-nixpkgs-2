From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: update build configuration
Date: Tue, 03 Jan 2023 02:55:08 +0000
Message-ID: <208745.rc1060253175@nixpkgs.nixlore.dev>
In-Reply-To: <208745.patch.53cbb123f577@nixpkgs.nixlore.dev>
References: <208745@nixpkgs.nixlore.dev> <208745.patch.53cbb123f577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208745#discussion_r1060253175
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/chrony/default.nix b/pkgs/tools/networking/chrony/default.nix
> @@ -1,28 +1,38 @@
> [...]
> +
> +  configureFlags = [
> +    "--enable-ntp-signd"
> +    "--sbindir=$(out)/bin"
> +    "--chronyrundir=/run/chrony"
> +  ] ++ lib.optional stdenv.isLinux "--enable-scfilter";
> +
> +  patches = [ ./makefile.patch ];

Please just add a comment to this line, or the `.patch` file itself, explaining its motivation. It's much easier to understand than having to come back here and realize it's for the cleanup you mentioned.
