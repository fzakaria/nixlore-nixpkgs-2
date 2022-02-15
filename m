From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Tue, 15 Feb 2022 23:06:46 +0000
Message-ID: <111518.rc807393075@nixpkgs.nixlore.dev>
In-Reply-To: <111518.rc805829775@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.rc805829775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r807393075
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -0,0 +1,219 @@
> [...]
> +        in
> +        {
> +          # Create systemd service for Nebula.
> +          "nebula@${netName}" = {
> +            description = "Nebula VPN service for ${netName}";
> +            wants = [ "basic.target" ];
> +            after = [ "basic.target" "network.target" ];
> +            before = [ "sshd.service" ];

There is a potential failure mode _specifically_ with Nebula here that advocates for this being removed. Nebula has had issues in the past where a failed DNS resolution can prevent the VPN from starting. If this prevents SSH from starting if Nebula fails, I'm not inclined to keep it.
