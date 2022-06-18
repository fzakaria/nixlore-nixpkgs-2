From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: conditionally provision required directories with StateDirectory
Date: Sat, 18 Jun 2022 14:26:58 +0000
Message-ID: <178154.rc900936092@nixpkgs.nixlore.dev>
In-Reply-To: <178154.patch.078a53824e87@nixpkgs.nixlore.dev>
References: <178154@nixpkgs.nixlore.dev> <178154.patch.078a53824e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178154#discussion_r900936092
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -839,9 +860,8 @@ in
>      users.users.prosody = mkIf (cfg.user == "prosody") {
>        uid = config.ids.uids.prosody;
>        description = "Prosody user";
> -      createHome = true;
>        inherit (cfg) group;
> -      home = "${cfg.dataDir}";
> +      home = cfg.dataDir;

is this still necessary for prosody to function?
