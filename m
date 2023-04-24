From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fprintd settings
Date: Mon, 24 Apr 2023 19:30:16 +0000
Message-ID: <217726.rc1175701111@nixpkgs.nixlore.dev>
In-Reply-To: <217726.patch.fcb86f699359@nixpkgs.nixlore.dev>
References: <217726@nixpkgs.nixlore.dev> <217726.patch.fcb86f699359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217726#discussion_r1175701111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -881,6 +881,26 @@ in
>  
>      security.pam.enableOTPW = mkEnableOption (lib.mdDoc "the OTPW (one-time password) PAM module");
>  
> +    security.pam.fprint = {
> +      maxTries = mkOption {
> +        type = types.int;

we also have only positive integers. There should also be one that allows to set a range.
