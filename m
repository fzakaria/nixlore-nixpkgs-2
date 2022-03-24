From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: Add server password support
Date: Thu, 24 Mar 2022 03:59:04 +0000
Message-ID: <165532.rc833895680@nixpkgs.nixlore.dev>
In-Reply-To: <165532.rc833884704@nixpkgs.nixlore.dev>
References: <165532@nixpkgs.nixlore.dev> <165532.rc833884704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165532#discussion_r833895680
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -71,10 +83,20 @@ in
> [...]
>        };
> +
> +      script = ''
> +        cmdArgs=(${escapeShellArgs cmdArgs})
> +        ${lib.optionalString (cfg.passwordFile != null) ''
> +          cmdArgs+=(
> +            "--password"
> +            "$(cat ${lib.escapeShellArg cfg.passwordFile})"

Now making use of `SYNCPLAY_PASSWORD` and also systemd's `LoadCredentials`, which is nice because then the `passwordFile` doesn't need to be accessible by the syncplay user.
