From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Wed, 05 May 2021 15:39:48 +0000
Message-ID: <121402.rc626681071@nixpkgs.nixlore.dev>
In-Reply-To: <121402.rc624539168@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev> <121402.rc624539168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#discussion_r626681071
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

is this a blocking matter?
