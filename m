From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails at boot, but starts fine after boot (with systemctl start wpa_supplicant)
Date: Mon, 23 Nov 2020 18:35:31 +0000
Message-ID: <101963.c732348669@nixpkgs.nixlore.dev>
In-Reply-To: <101963@nixpkgs.nixlore.dev>
References: <101963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101963#issuecomment-732348669
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry I missed the little arrow. The exit status is 255 (-1) and it's printing the usage: this confirms my theory that wpa_supplicant is being passed invalid options at boot. The fault is most likely in the following shell script:
https://github.com/NixOS/nixpkgs/blob/49dba2c4ad8c8d2d7d94db94366093f83af913ba/nixos/modules/services/networking/wpa_supplicant.nix#L235
