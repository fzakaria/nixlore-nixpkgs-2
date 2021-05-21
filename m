From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: protect created files
Date: Fri, 21 May 2021 23:50:29 +0000
Message-ID: <123941.rc637301355@nixpkgs.nixlore.dev>
In-Reply-To: <123941.rc637284631@nixpkgs.nixlore.dev>
References: <123941@nixpkgs.nixlore.dev> <123941.rc637284631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123941#discussion_r637301355
X-GitHub-Login: mweinelt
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

Though that looks like a scenario where the media history is shared among multiple homeservers or even outsourced to an S3 backend. Either way we could set the media directory 750 and thereby require group access to read and access it. Does that sound good?

Edit: I think this is a non-issue, since the state directory is 0700 anyway.
