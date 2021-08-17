From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: init module and test
Date: Tue, 17 Aug 2021 16:25:43 +0000
Message-ID: <128201.rc690531210@nixpkgs.nixlore.dev>
In-Reply-To: <128201.patch.645161b356d2@nixpkgs.nixlore.dev>
References: <128201@nixpkgs.nixlore.dev> <128201.patch.645161b356d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128201#discussion_r690531210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -0,0 +1,68 @@
> [...]
> +let
> +  cfg = config.services.navidrome;
> +  settingsFormat = pkgs.formats.json {};
> +in {
> +  options = {
> +    services.navidrome = {
> +      enable = mkEnableOption pkgs.navidrome.meta.description;
> +      settings = mkOption rec {

some white space to help differentiate the different options
```suggestion
    services.navidrome = {

      enable = mkEnableOption pkgs.navidrome.meta.description;
 
      settings = mkOption rec {
```
