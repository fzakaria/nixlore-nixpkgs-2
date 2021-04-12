From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 18:30:53 +0000
Message-ID: <119110.rc611861332@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611856295@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611856295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611861332
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -312,6 +317,7 @@ in {
>          ExecStartPre = let preStartScript = pkgs.writeScript "peertube-pre-start.sh" ''
>            #!/bin/sh
>            umask 077
> +          ${lib.optionalString ((cfg.redis.passwordFile != null) || (cfg.database.passwordFile != null)) ''

I know but if you remove the passwords again the old file is still there. So overriding with an empty file like before should be easier and work better.
