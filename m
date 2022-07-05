From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.3 -> 1.1.4 and clean up
Date: Tue, 05 Jul 2022 17:20:05 +0000
Message-ID: <180191.rc914026941@nixpkgs.nixlore.dev>
In-Reply-To: <180191.rc913977429@nixpkgs.nixlore.dev>
References: <180191@nixpkgs.nixlore.dev> <180191.rc913977429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180191#discussion_r914026941
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24846,7 +24846,9 @@ with pkgs;
>  
>    logiops = callPackage ../misc/drivers/logiops { };
>  
> -  logitech-udev-rules = callPackage ../os-specific/linux/logitech-udev-rules { };
> +  # ltunifi and solaar both provide udev rules but solaar's rules are more
> +  # up-to-date so we simply use that instead of having to maintain our own rules
> +  logitech-udev-rules = solaar.udev;

> This should go into `pkgs/top-level/aliases.nix`

...only if `logitech-udev-rules` is a backwards compatibility alias, right? I interpret it as a persistent alias, not something that should be removed, so I think the current location is fine. I guess @oxalica can clarify.
