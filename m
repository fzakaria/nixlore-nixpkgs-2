From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 13:13:48 +0000
Message-ID: <144174.rc741922906@nixpkgs.nixlore.dev>
In-Reply-To: <144174.rc741854446@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.rc741854446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741922906
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +          ${pkgs.lxd-image-server}/bin/lxd-image-server init
> +        '';
> +
> +        serviceConfig = {
> +          User = "lxd-image-server";
> +          Group = cfg.group;
> +          PermissionsStartOnly = true;

> tmpfiles "d" directive wants to cleanup the directory aswell... not sure if that's what i want

`tempfiles.d` does not want to cleanup a directory unless you pass it a cleanup argument.


Running a script as `root` is seldom needed. When there was a convenient option (`PermissionsStartOnly = true;`) almost **every single** NixOS module used it, even when there was absolutely no need to. Forcing developers to think and learn the proper way to do things seems like a good idea to me in exchange for 1 in 100 modules needing an inconvenient use of `ExecStartPre = "+" + (pkgs.writeScript "init.sh" "code to run as root")`. Additionally, `ExecStartPre` takes a list so you can combine `root` and non `root` scripts. Note that in your implementation you bunched everything together to run as `root`. See how convenient that was?
