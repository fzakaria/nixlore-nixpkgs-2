From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 10:49:31 +0000
Message-ID: <95854.rc479753794@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc479753069@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc479753069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479753794
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,194 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.matrix-appservice-irc = {
> +      description = "Matrix-IRC bridge";
> +      before = [ "matrix-synapse.service" ]; # So the registration can be used by Synapse
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        mask="$(umask)"

Looks like a mistake from the previous iteration, fixed and force-pushed.
