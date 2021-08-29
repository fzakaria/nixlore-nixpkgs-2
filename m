From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Sun, 29 Aug 2021 09:15:23 +0000
Message-ID: <135182.rc697984140@nixpkgs.nixlore.dev>
In-Reply-To: <135182.rc693796718@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.rc693796718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r697984140
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/distccd.nix b/nixos/modules/services/development/distccd.nix
> @@ -0,0 +1,144 @@
> [...]
> +        # not sure how I'm supposed to get distccd to "accept" running a binary
> +        # (the compiler) that's outside of /usr/lib.
> +        ExecStart = pkgs.writeShellScript "start-distccd" ''
> +          export PATH="${pkgs.distccMasquerade}/bin"
> +          ${cfg.package}/bin/distccd \
> +            --no-detach \
> +            --daemon \
> +            --log-level warning \

Sure, added.
