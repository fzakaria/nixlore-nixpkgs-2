From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cloudflared: init
Date: Thu, 28 Oct 2021 19:52:36 +0000
Message-ID: <141330.rc738712215@nixpkgs.nixlore.dev>
In-Reply-To: <141330.rc730252278@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev> <141330.rc730252278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330#discussion_r738712215
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +{
> +  meta.maintainers = with maintainers; [ pmc ];
> +
> +  options = {
> +    services.cloudflared = {
> +      enable = mkEnableOption "cloudflared";
> +      package = mkOption {

With this option, a user can override the cloudflared used in their system with another that might not be in nixpkgs (e.g. a newer version that isn't in their nixpkgs channel).
