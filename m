From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-hl2260d: init at 3.2.0-1
Date: Sun, 03 Sep 2023 21:51:20 +0000
Message-ID: <241283.rc1314321636@nixpkgs.nixlore.dev>
In-Reply-To: <241283.patch.91281e7f6b8a@nixpkgs.nixlore.dev>
References: <241283@nixpkgs.nixlore.dev> <241283.patch.91281e7f6b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241283#discussion_r1314321636
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hl2260d/default.nix b/pkgs/misc/cups/drivers/hl2260d/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "cups-brother-hl2260d";
> +  inherit version;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ cups ghostscript dpkg perl ];

Is `dpkg` really needed at runtime. If not, then it belongs into `nativeBuildInputs`.
