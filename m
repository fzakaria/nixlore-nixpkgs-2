From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] OpenVPN: allow passing credentials with file
Date: Sat, 02 Nov 2024 15:19:20 +0000
Message-ID: <239268.rc1826587029@nixpkgs.nixlore.dev>
In-Reply-To: <239268.patch.3fcece8b72ea@nixpkgs.nixlore.dev>
References: <239268@nixpkgs.nixlore.dev> <239268.patch.3fcece8b72ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239268#discussion_r1826587029
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -39,20 +39,30 @@ let
> [...]
> +      authUserPassUnsafeOption = optionalString (cfg.authUserPass != null) "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
> +            ${cfg.authUserPass.username}
> +            ${cfg.authUserPass.password}
> +      ''}";
> +
> +      authUserPassFileOption = optionalString (cfg.authUserPassFile != null) "auth-user-pass ${cfg.authUserPassFile}";
> +
> +      authUserPassOption = if (authUserPassFileOption != "") then authUserPassFileOption else authUserPassUnsafeOption;

If you add an assertion that only one of these options can be set (i.e. `cfg.authUserPass -> !cfg.authUserPassFile && cfg.authUserPassFile -> !cfg.authUserPass`) you could just add both `authUserPassUnsafeOption` and `authUserPassFileOption` to the result, as at least one of them will always be an empty string
