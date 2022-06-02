From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 18:36:23 +0000
Message-ID: <173937.rc888272489@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888157097@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888157097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888272489
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn3.nix b/nixos/modules/services/networking/openvpn3.nix
> @@ -0,0 +1,34 @@
> [...]
> +    ];
> +
> +    users.users.openvpn = {
> +      isSystemUser = true;
> +      group = "openvpn";
> +    };
> +
> +    users.groups.openvpn = {};

Oh. So you are telling me I should make UID fixed. Sorry, though you meant it should be made dynamic. This is a good point.

I don't think it's easy to change the group and user to `openvpn3`. But there are good news: `openvpn` user and group are already defined in Nixpkgs, and they aren't used anywhere. So we can just use what we already have. Also, as far as I can tell, there's no damage to be done: I don't think `openvpn` the legacy package can actually make use of the `openvpn` user, so it's perfect. Almost like all stars have aligned.
