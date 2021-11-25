From: "arthurl" <arthurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Thu, 25 Nov 2021 17:10:38 +0000
Message-ID: <147206.rc757049704@nixpkgs.nixlore.dev>
In-Reply-To: <147206.rc756068952@nixpkgs.nixlore.dev>
References: <147206@nixpkgs.nixlore.dev> <147206.rc756068952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147206#discussion_r757049704
X-GitHub-Login: arthurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,234 @@
> [...]
> +    users.users = mkIf (cfg.user == "lms") {
> +      lms = {
> +        isSystemUser = true;
> +        description = "LMS service user";
> +        name = cfg.user;
> +        group = "lms";
> +        home = cfg.home;
> +        createHome = true;

Honestly, I didn’t know systemd even had this option, which is exactly what is needed most of the time for a service. Changed.
