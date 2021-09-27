From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Mon, 27 Sep 2021 09:05:04 +0000
Message-ID: <134618.rc716498737@nixpkgs.nixlore.dev>
In-Reply-To: <134618.rc716474813@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.rc716474813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r716498737
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -155,6 +176,26 @@ in {
> [...]
> +
> +          See section "EnvironmentFile=" in <literal>systemd.exec(5)</literal>
> +          for a syntax reference.
> +
> +          This option can be used to safely include secrets (PSKs, passwords,
> +          etc.) in the <option>networking.wireless.networks</option> option.
> +
> +          For example, if you define your home wifi password as

I thought about this, but how would I show the file content given the option takes a filepath?
I would have to write `pkgs.writeText "secrets" ''...''`, which seems to suggest putting the secrets into the Nix store, again.
