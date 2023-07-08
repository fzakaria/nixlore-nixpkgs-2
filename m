From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sat, 08 Jul 2023 07:42:45 +0000
Message-ID: <240982.rc1257133583@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1256565701@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1256565701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1257133583
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,277 @@
> [...]
> +          default = {
> +            # Maps any IPv4 address x.y.z.t to 2001:db8::x.y.z.t and v.v.
> +            global.pool6 = "2001:db8::/96";
> +
> +            # Explicit address mappings
> +            eamt = [
> +              # 2001:db8:1:: ←→ 192.0.2.0
> +              { "ipv6 prefix": "2001:db8:1::/128", "ipv4 prefix": "192.0.2.0" }

> This is not valid Nix AFAIK

Yeah, sorry: I pasted the JSON and forgot to convert it.

> A "/128" prefix with just one hosts looks weird, and so does anIPv4 prefix without a subnet.

It's valid: see the SIIT example in https://nicmx.github.io/Jool/en/config-atomic.html
