From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 18:08:08 +0000
Message-ID: <165883.rc835942607@nixpkgs.nixlore.dev>
In-Reply-To: <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835942607
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,138 @@
> [...]
> +    ${optionalString ((icfg.password != null) || (icfg.passwordFile != null)) "passwd-on-stdin"}
> +    ${optionalString (icfg.certificate != null) "certificate=${icfg.certificate}"}
> +    ${optionalString (icfg.privateKey != null) "sslkey=${icfg.privateKey}"}
> +
> +    ${icfg.extraConfig}
> +  '';
> +  generateUnit = name: icfg: {
> +      description = "OpenConnect Interface -  ${name}";

Please keep indentation consistent at 2 spaces per level of indentation.
