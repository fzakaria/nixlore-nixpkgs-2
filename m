From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 17:56:55 +0000
Message-ID: <121402.rc624543096@nixpkgs.nixlore.dev>
In-Reply-To: <121402.rc624539168@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev> <121402.rc624539168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#discussion_r624543096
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

the AssertionError i included in the second comment line
it originates [here](https://github.com/liquidctl/liquidctl/blob/e907649a27131b0439a84ffce7d0bef0adbb2a34/liquidctl/keyval.py#L44)
