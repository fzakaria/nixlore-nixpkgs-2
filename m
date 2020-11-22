From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sun, 22 Nov 2020 07:53:24 +0000
Message-ID: <104530.rc528297492@nixpkgs.nixlore.dev>
In-Reply-To: <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528297492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dns-over-https.nix b/nixos/modules/services/networking/dns-over-https.nix
> @@ -0,0 +1,193 @@
> [...]
> +            bootstrap = mkOption {
> +              description = "Bootstrap DNS server to resolve the address of the upstream resolver";
> +              type = types.listOf types.str;
> +              default = [ "8.8.8.8:53" "8.8.4.4:53" ];
> +              example = [
> +                # Google's resolver, bad ECS, good DNSSEC
> +                "8.8.8.8:53"
> +                "8.8.4.4:53"

Bad ECS here?  That sounds wrong... or it needs more explanation.  I'm fairly confident that this pair of Google addresses has good [client subnet](https://www.rfc-editor.org/rfc/rfc7871.html) support over port 53.
