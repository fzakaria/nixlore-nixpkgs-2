From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Sat, 06 Jun 2020 18:30:20 +0000
Message-ID: <89662.rc436290130@nixpkgs.nixlore.dev>
In-Reply-To: <89662.rc436288760@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.rc436288760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r436290130
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -142,25 +142,28 @@ in
> [...]
> -        ${optionalString (cfg.domain != "") "rewriteDomain=${cfg.domain}"}
> -        UseTLS=${yesNo cfg.useTLS}
> -        UseSTARTTLS=${yesNo cfg.useSTARTTLS}
> -        #Debug=YES
> -        ${optionalString (cfg.authUser != "")       "AuthUser=${cfg.authUser}"}
> -        ${optionalString (cfg.authPassFile != null) "AuthPassFile=${cfg.authPassFile}"}
> -      '';
> +    services.ssmtp.settings = mkMerge [

Merge with it :+1:
