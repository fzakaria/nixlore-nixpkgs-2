From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: protect created files
Date: Fri, 21 May 2021 22:56:25 +0000
Message-ID: <123941.rc637285631@nixpkgs.nixlore.dev>
In-Reply-To: <123941.rc637284631@nixpkgs.nixlore.dev>
References: <123941@nixpkgs.nixlore.dev> <123941.rc637284631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123941#discussion_r637285631
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -719,6 +719,9 @@ in {
>            --config-path ${configFile} \
>            --keys-directory ${cfg.dataDir} \
>            --generate-keys
> +
> +        # restrict permissions on already existing signing keys
> +        chmod 0600 ${cfg.dataDir}/homeserver.signing.key

Is it actually possible to serve the media without going through synapse? That would be very reasonable IMHO but unlikely as synapse will fetch them lazily from other servers if they are missing from the local copy.
