From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 30 Jan 2021 15:48:13 +0000
Message-ID: <109393.rc567263206@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563157960@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563157960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567263206
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +      # NOTE for now nothing is installed into /etc/bee-clef/. these files are used as read-only from the packages.
> +      preStart = with cfg; ''
> +        ${pkgs.bee-clef}/ensure-clef-account "${data-dir}" "${pkgs.bee-clef}"
> +      '';
> +    };
> +
> +    users.users.bee-clef = {

This can be overridden, but adding this option or not is the module authors choice. So feel free to leave out if you wish.
