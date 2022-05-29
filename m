From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sun, 29 May 2022 11:57:05 +0000
Message-ID: <162484.rc884258870@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r884258870
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      description = ''root is required to function in nixos .
> +                      port 81 is set to default to allow nginx to reverse proxy into keter,
> +                      so that nginx can do ssl management.
> +                      You want that ip-from-header in the nginx setup case
> +                      so it's not set to 127.0.0.1.
> +                      Keep in mind root is overwritten by keterRoot.
> +                      which is required for the nix derivation.
> +                      '';

Just say something like "Global configuration for keter", maybe add a `longDescription` and definitely add a `defaultText = lib.literalExpression "[{ port = 81; TODO fill this in }]"`
