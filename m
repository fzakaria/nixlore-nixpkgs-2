From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 08:42:01 +0000
Message-ID: <251687.rc1434846155@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1434837104@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1434837104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434846155
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,214 @@
> [...]
> +      users.groups.cryptpad = {};
> +
> +      systemd.services.cryptpad = {
> +        description = "Cryptpad service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "networking.target" ];
> +        serviceConfig = {
> +          User = "cryptpad";

I was wondering that too. I decided against it in the end because `cryptpad` is such a unique name, it's unlikely to cause collisions or raise the need to be able to set it dynamically. Unless of course there is a best practices guideline that states all user and group names for services must have dynamic names.
I would leave it hardcoded for now and make it dynamic the first time someone raises an issue about it. Even if just to reduce the number of exposed options in the documentation. What do you think?
