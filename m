From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 15:28:51 +0000
Message-ID: <124435.rc639839395@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639839395
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +        {
> +          assertion = cfg.settings.global.server_name != null;
> +          message = "services.conduit.settings.global.server_name must be set.";
> +        }
> +        {
> +          assertion = cfg.settings.global.allow_federation -> cfg.iHaveReadTheFederationWarning;
> +          message = ''
> +            Upstream documentation contains the following warning:

Maybe mention conduit somewhere here instead of just in the last line. Might be more helpful to the user to grasp where the message came from.
