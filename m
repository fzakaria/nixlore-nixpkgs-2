From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Sat, 29 May 2021 00:25:44 +0000
Message-ID: <108055.rc641863286@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.53ae1b27db83@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.53ae1b27db83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r641863286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    assertions = [
> +      {
> +        assertion = !config.services.dnsmasq.enable;
> +        message = "pihole-ftl conflicts with dnsmasq";

```suggestion
        message = "pihole-ftl conflicts with dnsmasq. Please disable one of them.";
```
