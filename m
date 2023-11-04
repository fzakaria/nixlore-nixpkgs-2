From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 04 Nov 2023 20:12:57 +0000
Message-ID: <260006.rc1382453343@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1382452051@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1382452051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1382453343
X-GitHub-Login: aanderse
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

good catch! thank you, will fix on next push.
