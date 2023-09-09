From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: fix cross
Date: Sat, 09 Sep 2023 14:19:58 +0000
Message-ID: <225111.rc1320576195@nixpkgs.nixlore.dev>
In-Reply-To: <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
References: <225111@nixpkgs.nixlore.dev> <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225111#discussion_r1320576195
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -40,6 +47,19 @@ stdenv.mkDerivation rec {
> [...]
> +    })
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/void-linux/void-packages/8c1f637c706483577a22c8d4f2d06d5f041c9093/srcpkgs/notmuch/patches/0005-configure-drop-gmime-session-key-extraction-support-.patch";
> +      hash = "sha256-FXnNtkTqV7ZSIObQSwGu6THX0Rgvj4WeJySTIcJea1Y=";
> +    })
> +  ];
> +
> +  XAPIAN_CONFIG = "${xapian}/bin/xapian-config";

This doesn't seem like it would behave well in a cross compilation...
