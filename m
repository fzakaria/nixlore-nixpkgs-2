From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: init module
Date: Sun, 06 Feb 2022 19:29:46 +0000
Message-ID: <158321.rc800223091@nixpkgs.nixlore.dev>
In-Reply-To: <158321.patch.4e6d5b46b270@nixpkgs.nixlore.dev>
References: <158321@nixpkgs.nixlore.dev> <158321.patch.4e6d5b46b270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158321#discussion_r800223091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/easyeffects.nix b/nixos/modules/services/desktops/pipewire/easyeffects.nix
> @@ -0,0 +1,45 @@
> [...]
> +{
> +  meta.maintainers = with lib.maintainers; [ starcraft66 ];
> +
> +  options = {
> +    services.pipewire.easyeffects = {
> +      enable = lib.mkEnableOption "Audio effects for PipeWire applications.";
> +
> +      package = lib.mkOption {

This is a leaf package so you can easily just use overlay to change the derivation.
