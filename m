From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/microbin: init
Date: Thu, 19 Oct 2023 12:36:11 +0000
Message-ID: <255641.rc1365455449@nixpkgs.nixlore.dev>
In-Reply-To: <255641.patch.32a04e9a8486@nixpkgs.nixlore.dev>
References: <255641@nixpkgs.nixlore.dev> <255641.patch.32a04e9a8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255641#discussion_r1365455449
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/microbin/default.nix b/nixos/modules/services/web-apps/microbin/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    };
> +    cli-args = mkOption {
> +      type = types.str;
> +      description = "See https://microbin.eu/documentation/";
> +      example = ''
> +        --port 8080 --highlightsyntax --gc-days 100 --qr --no-listing --wide --no-eternal-pasta
> +      '';
> +    };

Just a consistency thing: most modules call this option `extraArgs`, and it has a type of `listOf str`. There's no guideline saying it has to be this, but it's nice if users can feel a bit of familiarity when using the module.
