From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 24 Jun 2023 09:18:54 +0000
Message-ID: <221318.rc1240654978@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1240654978
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -707,6 +752,9 @@ in {
>  
>      services.matrix-synapse.configFile = configFile;
>  
> +    # default them, so they are additive
> +    services.matrix-synapse.settings.extras = lib.mkDefault defaultExtras;

These would be additive when using `services.matrix-synapse.settings.extras = lib.mkDefault [ "my" "extras" ];`, when omitting this `mkDefault` here, only `my` & `extras` would be set.

Iow the `mkDefault` isn't needed here.
