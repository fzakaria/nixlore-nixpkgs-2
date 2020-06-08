From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Mon, 08 Jun 2020 13:21:38 +0000
Message-ID: <89662.rc436694672@nixpkgs.nixlore.dev>
In-Reply-To: <89662.rc436358955@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.rc436358955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r436694672
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -21,9 +21,11 @@ in
> [...]
>      (mkRenamedOptionModule [ "networking" "defaultMailServer" "useSTARTTLS" ] [ "services" "ssmtp" "useSTARTTLS" ])
>      (mkRenamedOptionModule [ "networking" "defaultMailServer" "authUser" ] [ "services" "ssmtp" "authUser" ])
> -    (mkRenamedOptionModule [ "networking" "defaultMailServer" "authPass" ] [ "services" "ssmtp" "authPass" ])
>      (mkRenamedOptionModule [ "networking" "defaultMailServer" "authPassFile" ] [ "services" "ssmtp" "authPassFile" ])
>      (mkRenamedOptionModule [ "networking" "defaultMailServer" "setSendmail" ] [ "services" "ssmtp" "setSendmail" ])
> +
> +    (mkRemovedOptionModule [ "networking" "defaultMailServer" "authPass" ] "Use services.ssmtp.authPassFile instead")
> +    (mkRemovedOptionModule [ "services" "ssmtp" "authPass" ] "Use services.ssmtp.authPassFile instead")

`authPass has been removed since it leaks the clear-text password into the world-readable store. Use authPassFile instead and make sure it's not a store path`.

Just mentioning this to make sure that we spread the knowledge about this :)
