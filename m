From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sat, 12 Feb 2022 12:35:08 +0000
Message-ID: <159187.rc805156720@nixpkgs.nixlore.dev>
In-Reply-To: <159187.rc804563895@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.rc804563895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r805156720
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -112,7 +111,10 @@ in
>  
>    options = {
>      services.logrotate = {
> -      enable = mkEnableOption "the logrotate systemd service";
> +      enable = mkEnableOption "the logrotate systemd service" // {

Keep `enable`. At some point someone is going to come back to this PR and complain that `logrotate` is on their system. I promise. It will be good to tell them how easy it is to disable via `enable = false;`.
