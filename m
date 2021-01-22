From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Fri, 22 Jan 2021 12:18:20 +0000
Message-ID: <109711.rc562593670@nixpkgs.nixlore.dev>
In-Reply-To: <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r562593670
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,371 @@
> [...]
> +      "d ${cfg.dataDir}/storage/framework/cache    0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/framework/sessions 0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/framework/views    0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/logs               0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/uploads            0700 ${user} ${group} - -"
> +    ];
> +
> +    users = {

Often, though not always, we only provision a user if `cfg.user` has not been customized. If the sysadmin deviates from the default of `bookstack` it likely implies they are doing something custom. I would recommend you follow this pattern, though this is not a hard requirement and only my opinion - what you currently have is acceptable and exists in NixOS elsewhere as well.
