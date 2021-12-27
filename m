From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Mon, 27 Dec 2021 13:31:38 +0000
Message-ID: <152333.rc775500370@nixpkgs.nixlore.dev>
In-Reply-To: <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775500370
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,80 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      path = cfg.path;
> +      serviceConfig = {
> +        Type = "simple";
> +        User = user;
> +        WorkingDirectory = "${webhook}";
> +        ExecStart = ''
> +          ${webhook}/bin/webhook -hooks ${settingsJSON} -verbose

this is much too sparse. webhook provides a lot of useful/necessary options, eg `-port` or `-cert`. there should be a way to set those from this module; other modules commonly opt for an `extraOptions` option that is spliced into the command invocation. some options may even warrant having their own nixos option.
