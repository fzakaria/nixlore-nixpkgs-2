From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Sun, 07 May 2023 14:24:42 +0000
Message-ID: <208363.rc1186862824@nixpkgs.nixlore.dev>
In-Reply-To: <208363.rc1186703610@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.rc1186703610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1186862824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -1,129 +1,210 @@
> [...]
> +        su = mkSetuidRoot "${pkgs.shadow.su}/bin/su";
> +        sg = mkSetuidRoot "${pkgs.shadow.out}/bin/sg";
> +        newgrp = mkSetuidRoot "${pkgs.shadow.out}/bin/newgrp";
> +        newuidmap = mkSetuidRoot "${pkgs.shadow.out}/bin/newuidmap";
> +        newgidmap = mkSetuidRoot "${pkgs.shadow.out}/bin/newgidmap";
> +      } // optionalAttrs config.users.mutableUsers {
> +        chsh = mkSetuidRoot "${pkgs.shadow.out}/bin/chsh";
> +        passwd = mkSetuidRoot "${pkgs.shadow.out}/bin/passwd";

see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/nexttrace.nix#L11
