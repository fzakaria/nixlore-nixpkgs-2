From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: refactor assertions for missing listener resources
Date: Wed, 20 Sep 2023 13:48:46 +0000
Message-ID: <256289.rc1331665954@nixpkgs.nixlore.dev>
In-Reply-To: <256289.rc1331462851@nixpkgs.nixlore.dev>
References: <256289@nixpkgs.nixlore.dev> <256289.rc1331462851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256289#discussion_r1331665954
X-GitHub-Login: Ma27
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

So it just occurred to me that this will also fix `registerNewMatrixUser` when using workers (and not serving `client` from the main process anymore).

Fixed, thanks!
