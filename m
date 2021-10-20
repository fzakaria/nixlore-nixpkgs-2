From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: init at 1.0.4
Date: Wed, 20 Oct 2021 21:08:42 +0000
Message-ID: <142058.rc733147606@nixpkgs.nixlore.dev>
In-Reply-To: <142058.rc732578322@nixpkgs.nixlore.dev>
References: <142058@nixpkgs.nixlore.dev> <142058.rc732578322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142058#discussion_r733147606
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +, meteor_demodulator ? true
> +, radio ? true
> +, weather_sat_decoder ? true
> +# Misc
> +, discord_presence ? true
> +, frequency_manager ? true
> +, recorder ? true
> +, rigctl_server ? true

Not sure we need it but I could imagine a scenario where it is useful: keep the closure size small, for e.g. some embedded device application. Most of these are libraries to access different radio devices, but you realistically only have one or maybe two different SDRs in use.
