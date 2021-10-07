From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Thu, 07 Oct 2021 20:19:02 +0000
Message-ID: <139948.rc724503095@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc719254076@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc719254076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r724503095
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +  # Allow overriding leaves of the default config despite types.attrs not doing any merging.
> +  jibriConfig = recursiveUpdate defaultJibriConfig cfg.config;
> +  configFile = pkgs.writeText "jibri.conf" (toHOCON { jibri = jibriConfig; });
> +in
> +{
> +  options.services.jibri = with types; {
> +    enable = mkEnableOption "Jitsi BRoadcasting Infrastructure";
> +    config = mkOption {

Hmm, I see numerous examples throughout nixpkgs of using `config` as it is used here. Most significantly, this is how it is done in the existing [jitsi-meet module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/jitsi-meet.nix#L54) so I'm going to leave it this way unless there is something I'm missing.
