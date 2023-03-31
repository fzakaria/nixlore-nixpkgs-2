From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option to control how pam_unix hashes passwords
Date: Fri, 31 Mar 2023 09:07:27 +0000
Message-ID: <208603.rc1154226720@nixpkgs.nixlore.dev>
In-Reply-To: <208603.patch.5d7cd2ddb06a@nixpkgs.nixlore.dev>
References: <208603@nixpkgs.nixlore.dev> <208603.patch.5d7cd2ddb06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208603#discussion_r1154226720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1184,6 +1184,19 @@ in
> [...]
>  
> +    security.pam.unixAuthArgs = mkOption {
> +      default = "sha512";
> +      type = types.str;
> +      description = lib.mdDoc ''
> +        Arguments to the pam_unix module.
> +
> +        Consider switching to "yescrypt rounds=10" for

I could easily find sources that recommend yescrypt over sha512 on the internet but none of those mentioned that you should use 10 rounds. I would leave that out of the recommendation for now.
