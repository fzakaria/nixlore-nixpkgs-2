From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: refactor assertions for missing listener resources
Date: Wed, 20 Sep 2023 11:02:43 +0000
Message-ID: <256289.rc1331462851@nixpkgs.nixlore.dev>
In-Reply-To: <256289.patch.d004375485fd@nixpkgs.nixlore.dev>
References: <256289@nixpkgs.nixlore.dev> <256289.patch.d004375485fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256289#discussion_r1331462851
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -937,6 +936,13 @@ in {
>  
>    config = mkIf cfg.enable {
>      assertions = [
> +      {
> +        assertion = lib.any (listenerSupportsResource "client") cfg.settings.listeners;

Is this really required? I admittedly don't know the entire Client-Server API but would it be possible to have a worker handle all C-S API requests?
