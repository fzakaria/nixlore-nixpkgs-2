From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 18:37:41 +0000
Message-ID: <133542.rc1452666068@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452666068
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -749,6 +749,8 @@ in
>      boot.kernel.sysctl."fs.inotify.max_user_instances" = mkDefault 524288;
>      boot.kernel.sysctl."fs.inotify.max_user_watches" = mkDefault 524288;
>  
> +    programs.gnupg.agent.pinentryPackage = lib.mkDefault pkgs.pinentry-gnome3;

One thing to consider is the behaviour when multiple DEs are installed.
