From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Wed, 05 Aug 2020 04:34:59 +0000
Message-ID: <93584.rc465466626@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc465233063@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc465233063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r465466626
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -45,6 +45,12 @@ let
>    inherit (config.system) stateVersion;
>  
>  in {
> +
> +  imports = [
> +    ( mkRemovedOptionModule [ "services" "nextcloud" "nginx" "enable" ]
> +      "The nextcloud module dropped support for other webservers than nginx.")

That's not entirely true. One also has to change the `listen.owner` and `listen.group` of phpfpm to something else than nginx and also add the user of the new webserver to `users.groups.nextcloud.members`. Should I add an example for disabling nginx to the deprecation text?

>We should mention this in the release notes. The rollout of the new config can take quite long due to the recursive chgrp

As I explained in my last comment, The rollout won't take any longer than the normal startup of the previous implementation. Therefore I think it's unnecessary to state anything in the release notes. Do you agree?
