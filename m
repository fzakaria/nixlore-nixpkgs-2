From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sun, 22 Nov 2020 10:37:39 +0000
Message-ID: <104530.rc528315508@nixpkgs.nixlore.dev>
In-Reply-To: <104530.rc528297492@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.rc528297492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528315508
X-GitHub-Login: dwoffinden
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

Yeah, the example config upstream seems to contradict itself, likely a mistake:

https://github.com/m13253/dns-over-https/blob/b74220718f8ed0e09f2f2f09205039af556845e1/doh-client/doh-client.conf#L21 vs https://github.com/m13253/dns-over-https/blob/b74220718f8ed0e09f2f2f09205039af556845e1/doh-client/doh-client.conf#L67
