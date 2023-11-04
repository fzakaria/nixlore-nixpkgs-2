From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 04 Nov 2023 20:07:54 +0000
Message-ID: <260006.rc1382452051@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1382452051
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,682 @@
> [...]
> 
> -    users.users.prosody = mkIf (cfg.user == "prosody") {
> -      uid = config.ids.uids.prosody;
> -      description = "Prosody user";
> -      inherit (cfg) group;
> -      home = cfg.dataDir;
> +    warnings =
> +      optionals (cfg.modules != { }) [ "The option `services.prosody.modules' has been and split into two separate options: `services.prosody.settings.modules_enabled' and `services.prosody.settings.modules_enabled'." ] ++

There is a typo here, I guess the latter should be `modules_disabled`.
