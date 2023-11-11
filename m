From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sat, 11 Nov 2023 12:53:44 +0000
Message-ID: <245394.rc1390222018@nixpkgs.nixlore.dev>
In-Reply-To: <245394.rc1367958823@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.rc1367958823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1390222018
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -77,6 +77,14 @@ let
> [...]
> +    api-origin = mkOption {
> +      description = lib.mdDoc "Origin URL for API, 100 more than web.";
> +      type = types.str;
> +      default = "http://${cfg.listenAddress}:${toString (cfg.${srv}.port + 100)}";
> +      defaultText = lib.literalMD ''
> +        `"http://''${`[](#opt-services.sourcehut.listenAddress)`}:''${toString (`[](#opt-services.sourcehut.${srv}.port)` + 100)}"`
> +      '';
> +    };

Again, I'd rather do this as a separate PR. It's not breaking anything currently, so let's keep at this for this PR.
