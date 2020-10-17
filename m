From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pdns-recursor: use upstream systemd unit
Date: Sat, 17 Oct 2020 23:22:37 +0000
Message-ID: <100892.rc506994567@nixpkgs.nixlore.dev>
In-Reply-To: <100892.rc506993876@nixpkgs.nixlore.dev>
References: <100892@nixpkgs.nixlore.dev> <100892.rc506993876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100892#discussion_r506994567
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -172,46 +169,26 @@ in {
> [...]
> -        configPath=${dataDir}/recursor.conf
> -        if [ "$(realpath $configPath)" != "${configFile}" ]; then
> -          rm -f $configPath
> -          ln -s ${configFile} $configPath
> -        fi
> -      '';
> +    users.users.pdns-recursor = {
> +      isSystemUser = true;

I need to add one more commit mentioning that the location of the socket has changed! I'll add an additional commit for release notes during hackday tomorrow.
