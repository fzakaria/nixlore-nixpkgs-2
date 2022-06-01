From: "majestrate" <majestrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Wed, 01 Jun 2022 18:38:16 +0000
Message-ID: <175335.rc887184788@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885719028@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885719028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r887184788
X-GitHub-Login: majestrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,144 @@
> [...]
> +                default = "127.3.2.1";
> +                example = "127.3.2.1";
> +                description = "Address to bind to for handling DNS requests.";
> +              };
> +
> +              upstream = mkOption {
> +                type = listOf str;
> +                default = [ "1.1.1.1" ];

> You are not supposed to parse resolv.conf yourself. There are libraries for that like glibs resolver. Also most programming language should just do that on their own and provide you a way to resolve domain names.

we need a programmatic way via libc to get which dns resolvers are currently in use. we can get this via systemd-resolved if we need to, currently unimplemented, we can likely in the 0.9.10 tag. but... systemd-resolved lets us only route gtlds to our resolver in lokinet, we do this now but only when exit usage is off, to prevent dns leaks via dhcp dns options we shove all dns queries to lokinet when exit node is in use, ideally you want dnscrypt-proxy as upstream dns here. eventually i want to put native dnscrypt support in our daemon but lots of todo items there. also scope creep from being forced to support windows is making adding nice features for non shit platform happen slower.
