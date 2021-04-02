From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Fri, 02 Apr 2021 19:41:21 +0000
Message-ID: <91318.rc606390057@nixpkgs.nixlore.dev>
In-Reply-To: <91318.patch.20481bd027e3@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev> <91318.patch.20481bd027e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#discussion_r606390057
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-proxy-rust.nix b/nixos/modules/services/networking/doh-proxy-rust.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = "doh-proxy-rust service user";
> +    };
> +
> +    systemd.services.doh-proxy-rust = {
> +      description = "doh-proxy-rust";
> +      after = [ "network.target" "nss-lookup.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      confinement = {

While I'm sure @aszlig would love to see this... we don't actually use `confinement` anywhere else in our module system.

@flokli @andir @arianvp @Mic92 what do you all think about using `confinement` in upstream NixOS modules?
