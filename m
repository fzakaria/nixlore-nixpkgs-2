From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.smbclient: init at 1.0.4
Date: Mon, 08 Feb 2021 23:44:44 +0000
Message-ID: <111515.rc572456651@nixpkgs.nixlore.dev>
In-Reply-To: <111515.rc567618752@nixpkgs.nixlore.dev>
References: <111515@nixpkgs.nixlore.dev> <111515.rc567618752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111515#discussion_r572456651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/smbclient/default.nix b/pkgs/development/php-packages/smbclient/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +  pname = "smbclient";
> +  version = "1.0.4";
> +  sha256 = "07p72m5kbdyp3r1mfxhiayzdvymhc8afwcxa9s86m96sxbmlbbp8";
> +
> +  LIBSMBCLIENT_INCDIR = "${pkgs.samba.dev}/include/samba-4.0";
> +
> +  nativeBuildInputs = [ pkgs.pkg-config ];
> +  buildInputs = [ pkgs.samba.dev ];

Also should just be `samba`, since we want a library here. (Though it will work either way because inputs ignore the derivation outputs.
