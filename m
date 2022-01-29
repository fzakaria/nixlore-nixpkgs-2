From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix crashes on large datanodes
Date: Sat, 29 Jan 2022 02:33:44 +0000
Message-ID: <153596.rc794986814@nixpkgs.nixlore.dev>
In-Reply-To: <153596.rc785469028@nixpkgs.nixlore.dev>
References: <153596@nixpkgs.nixlore.dev> <153596.rc785469028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153596#discussion_r794986814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -163,6 +175,8 @@ in
>          User = "elasticsearch";
>          PermissionsStartOnly = true;
>          LimitNOFILE = "1024000";
> +        Restart = "always";
> +        TimeoutStartSec = "infinity";

> Also, infinite startup timeouts are not unprecedented in nixpkgs:

Except maybe clout-init those are also not great choices.

> If infinity being too long is just a matter of your personal taste

it is the essence of infinity that it could take to the end of time. You want predictable and reliable service management. If it normally takes 15 minutes to boot up, you can set the timeout to 30 or 60 minutes if you want to be sure but after that you want to check why it is taking so long, instead of waiting another X hours after someone noticed. So it is a really poor choice to have the default at infinity if 99% of the time it is done in 15 minutes or less because people do not change defaults and are then surprised why the default is not something reasonable which safe guards you against stupid mistakes.

And it is not pointless to kill the elasticsearch server at some point because if it is already taking two days to start I do not think it will start at all and someone should investigate why it is taking so much longer than normal. Maybe the disk is slowly dying, network degradation or the server has to much load and starves to death.

cloud-init could be an exception in the above but I believe that the other services should also have a lower timeout except maybe if they handle it very well themselves. Then we have the question why they do it in the first place, if systemd can already do it.

I mean we can merge it like this but I don't think it is a good idea and choice.
