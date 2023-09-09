From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Sat, 09 Sep 2023 16:41:53 +0000
Message-ID: <253995.rc1320605731@nixpkgs.nixlore.dev>
In-Reply-To: <253995.r1618670809@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.r1618670809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1320605731
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,70 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services = {
> +      frp-client = {
> +        wants = [ "network-online.target" ];

`man systemd.special`:

> Units that strictly require a configured network connection should pull in network-online.target (via a Wants= type dependency) and order themselves after it.

```suggestion
        wants = [ "network-online.target" ];
        after = [ "network-online.target" ];
```
