From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Sun, 26 Jul 2020 20:54:43 +0000
Message-ID: <93777.rc460572390@nixpkgs.nixlore.dev>
In-Reply-To: <93777.patch.e1973fff10e5@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.patch.e1973fff10e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460572390
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.matrix-corporal = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser="yes";

`DynamicUser = true;` preferred. Please be consistent with spacing.
