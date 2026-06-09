From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernation resume fails when Nixos upgraded from 20.09 to 22.05
Date: Tue, 09 Jun 2026 02:58:38 +0000
Message-ID: <184568.c4655605921@nixpkgs.nixlore.dev>
In-Reply-To: <184568@nixpkgs.nixlore.dev>
References: <184568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184568#issuecomment-4655605921
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in hindsight, I used to mess with hardware-configuration.nix, which is a no no. That's were my custom swap partition was configured. It seems like swap could become de-configured by a nixos-generate-config call mid-hibernation and cause these problems.
