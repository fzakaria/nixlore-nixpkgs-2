From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: init at 0.17.1
Date: Thu, 28 May 2020 18:08:40 +0000
Message-ID: <89106.rc432026297@nixpkgs.nixlore.dev>
In-Reply-To: <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
References: <89106@nixpkgs.nixlore.dev> <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89106#discussion_r432026297
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,121 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.matrix-appservice-irc = {
> +      description = "Matrix-IRC bridge";
> +      before = [ "matrix-synapse.service" ]; # So the registration can be used by Synapse
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        mask="$(umask)"

What is the reason for this assignment if you're not using it below?
