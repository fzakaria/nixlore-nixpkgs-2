From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Mon, 11 Sep 2023 22:56:35 +0000
Message-ID: <215137.rc1322155965@nixpkgs.nixlore.dev>
In-Reply-To: <215137.rc1322130418@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.rc1322130418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1322155965
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "google";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1my93m1rx08kn2yms6k8w43byr8k61r1nra4b082j8b393wwxkqc";
> +  };
> +  vendorSha256 = null;
> +
> +  ldflags = [ "-s" "-w" ];

These are there in order to strip the executable; @azahi suggested them in a [previous comment](https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1099313891) here and referenced the Go-wide (pan-Go?..) issue <https://github.com/NixOS/nixpkgs/issues/177698>. For my part, I’m not sure if this warrants a comment or not.
