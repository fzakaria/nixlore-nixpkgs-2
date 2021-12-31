From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Fri, 31 Dec 2021 15:12:24 +0000
Message-ID: <144590.rc777020879@nixpkgs.nixlore.dev>
In-Reply-To: <144590.rc777010781@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev> <144590.rc777010781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#discussion_r777020879
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -207,6 +207,15 @@ let
>          type = with types; listOf (submodule (routeOpts 4));
>          description = ''
>            List of extra IPv4 static routes that will be assigned to the interface.
> +          If the route type is the default <literal>unicast</literal>, then

Yes, your version is better.
I added the `<warning></warning>` block.
I kept the paragraph "If you want consistency between the two implementations [...]". Do you think I should remove that too?
