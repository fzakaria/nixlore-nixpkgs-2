From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thelounge: add ensureUsers option
Date: Sun, 30 Jan 2022 00:42:26 +0000
Message-ID: <156796.rc795109343@nixpkgs.nixlore.dev>
In-Reply-To: <156796.rc795106844@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev> <156796.rc795106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796#discussion_r795109343
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -88,16 +140,53 @@ in
> [...]
> +          ''
> +            if [ ! -e ${path} ]; then
> +              ${if options.hashedPassword != null then ''
> +                PASSWORD=${escapeShellArg options.hashedPassword}
> +              '' else ''
> +                PASSWORD="$(<${escapeShellArg options.hashedPasswordFile})"
> +                export PASSWORD
> +              ''}

It shouldn't. `jq` won't complain about missing environment variables, though - it just reads them as `null`.
