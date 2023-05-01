From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Mon, 01 May 2023 16:46:28 +0000
Message-ID: <227401.rc1181711433@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1181711433
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -270,6 +328,20 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    assertions = [{
> +      assertion = cfg.tls.loader == "file" -> (
> +        cfg.tls.certificates != null &&
> +        length cfg.tls.certificates > 0 &&
> +        all (attrs: attrs ? certPath && attrs ? keyPath) cfg.tls.certificates

I'm not sure, but shouldn't the existence of these attributes be checked by the submodule? (Not 100% sure)
