From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sat, 13 Feb 2021 07:04:37 +0000
Message-ID: <112972.rc575632055@nixpkgs.nixlore.dev>
In-Reply-To: <112972.patch.8c77085b183b@nixpkgs.nixlore.dev>
References: <112972@nixpkgs.nixlore.dev> <112972.patch.8c77085b183b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972#discussion_r575632055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -1,31 +1,48 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/azlux/pymumble/pull/99/commits/b85548a0e1deaac820954b1c0b308af214311a14.patch";
> +      sha256 = "0w9dpc87rny6vmhi634pih1p97b67jm26qajscpa9wp6nphdlxlj";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's/\(.*\)==.*/\1/' requirements.txt

This relaxes the version requirements, right?
