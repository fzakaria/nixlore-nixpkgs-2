From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzsz: add patch for CVE-2018-10195
Date: Sat, 24 Jul 2021 20:56:04 +0000
Message-ID: <131377.rc676043806@nixpkgs.nixlore.dev>
In-Reply-To: <131377.patch.edc01d05a925@nixpkgs.nixlore.dev>
References: <131377@nixpkgs.nixlore.dev> <131377.patch.edc01d05a925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131377#discussion_r676043806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lrzsz/default.nix b/pkgs/tools/misc/lrzsz/default.nix
> @@ -8,6 +8,16 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      name = "CVE-2018-10195.patch";
> +      url = "https://bugzilla.redhat.com/attachment.cgi?id=79507";
> +      sha256 = "0jlh8w0cjaz6k56f0h3a0h4wgc51axmrdn3mdspk7apjfzqcvx3c";
> +    })
> +  ];
> +
> +  buildInputs = [ gettext ];

You are sure this is not nativeBuildInputs.
