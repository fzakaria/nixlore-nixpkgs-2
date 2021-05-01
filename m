From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 17:28:26 +0000
Message-ID: <121402.rc624539714@nixpkgs.nixlore.dev>
In-Reply-To: <121402.rc624539168@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev> <121402.rc624539168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#discussion_r624539714
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
> @@ -2,40 +2,58 @@
> [...]
> +
> +    mkdir -p $out/lib/udev/rules.d
> +    cp extra/linux/71-liquidctl.rules $out/lib/udev/rules.d/.
> +  '';
> +
> +  # attempts to find or create /var/run/liquidctl?
> +  # AssertionError: Could not get a suitable place to store runtime data
> +  #pythonImportsCheck = [ "liquidctl" ];

the comment above explains why both pythonImportCheck and doCheck are disabled
(i commented it out rather than to leave it out to make it clearer that these should get uncommented (by someone more competent than me) (and to keep the information around that the `pytest` input is required))
