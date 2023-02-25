From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 25 Feb 2023 13:54:50 +0000
Message-ID: <216245.rc1117928203@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1117928203
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +with lib; let
> +  cfg = config.services.howdy;
> +  settingsType = pkgs.formats.ini { };
> +in
> +{
> +  options = {
> +    services.howdy = {
> +      enable = mkEnableOption (mdDoc "Howdy and PAM module for face recognition");

```suggestion
      enable = mkEnableOption (mdDoc "Howdy and PAM module for face recognition. See `services.linux-enable-ir-emitter` for enabling the IR emitter support.");
```
