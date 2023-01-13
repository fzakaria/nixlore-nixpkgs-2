From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 13 Jan 2023 13:37:59 +0000
Message-ID: <208685.rc1069468619@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068276202@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068276202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1069468619
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    repo = "open-ath9k-htc-firmware";
> +  } // (if enableUnstable then {
> +    rev = "d856466a068afe4069335257c0d28295ff777d92";
> +    hash = "sha256-9OE6qYGABeXjf1r/Depd+811EJ2e8I0Ni5ePHSOh9G4=";
> +  } else {
> +    rev = finalAttrs.version;
> +    hash = "sha256-Q/A0ryIC5E1pt2Sh7o79gxHbe4OgdlrwflOWtxWSS5o=";
> +  }));

Okay, see 5b0d8e8b16c2a39f02b2d2edc96b9552fb1234d7; is that what you meant?

If so I will push an additional commit that moves the (large) `let common = ...;` into a separate `common.nix`.  But that will make the diffs harder to read so let's clear up all the other issues and then I'll do that right before the final squash+merge.
