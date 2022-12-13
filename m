From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 13 Dec 2022 16:33:09 +0000
Message-ID: <204713.rc1047411061@nixpkgs.nixlore.dev>
In-Reply-To: <204713.patch.b0f1bebc7c9e@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev> <204713.patch.b0f1bebc7c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#discussion_r1047411061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/mdcheck.nix b/nixos/modules/services/hardware/mdcheck.nix
> @@ -0,0 +1,62 @@
> [...]
> +    '');
> +
> +    checkStart = mkOption {
> +      type = types.str;
> +      default = "Sun *-*-1..7 1:00:00";
> +      description = lib.mdDoc ''
> +        systemd OnCalendar expression for when to start an mdcheck operation.
> +        The default is to begin on the first Sunday of every month at 1am.

We should link to the doc of that.

Can we add some random offset?

Also first Sunday seems like an arbitrary choice to me. Why not the 1 first day or 1st Saturday? Maybe we should conver this to an example and let the user choose
