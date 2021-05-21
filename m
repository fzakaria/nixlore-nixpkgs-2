From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: protect created files
Date: Fri, 21 May 2021 23:18:27 +0000
Message-ID: <123941.rc637294443@nixpkgs.nixlore.dev>
In-Reply-To: <123941.rc637284631@nixpkgs.nixlore.dev>
References: <123941@nixpkgs.nixlore.dev> <123941.rc637284631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123941#discussion_r637294443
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

I wonder if it encapsulates the message in some form; though I only see `blob:` scheme urls for images in element. In fact I don't see the images being transfered in the networking tab of browser tools, at least not as images.
