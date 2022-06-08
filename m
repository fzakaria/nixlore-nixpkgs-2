From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 08 Jun 2022 20:16:33 +0000
Message-ID: <162484.rc892823443@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r892823443
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      # root is required to function in nixos .
> +      # port 81 is set to default to allow nginx to reverse proxy into keter,
> +      # so that nginx can do ssl management.
> +      # You want that ip-from-header in the nginx setup case
> +      # so it's not set to 127.0.0.1.
> +      # Keep in mind root is overwritten by keterRoot.
> +      # which is required for the nix derivation.
> +      defaultText = lib.literalExpression "{ip-from-header = true; listeners = [{host = \"*4\"; port = 81;}];}";

Also format this little snippet and maybe actually switch it to `''` since in this case not needing to escape (`\"`) would be beneficial.
