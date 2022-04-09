From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{postfix,mailman}: fix ordering between services
Date: Sat, 09 Apr 2022 18:31:16 +0000
Message-ID: <167324.rc846667248@nixpkgs.nixlore.dev>
In-Reply-To: <167324.rc846666001@nixpkgs.nixlore.dev>
References: <167324@nixpkgs.nixlore.dev> <167324.rc846666001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167324#discussion_r846667248
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -311,9 +311,14 @@ in {
>        socketConfig.ListenStream = "/run/mailman-web.socket";
>      };
>      systemd.services = {
> +      postfix = lib.mkIf cfg.enablePostfix {
> +        after = [ "mailman.service" ];

Oh, yes it would.  I'll change that.
