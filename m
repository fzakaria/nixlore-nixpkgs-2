From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Mon, 12 Apr 2021 15:10:21 +0000
Message-ID: <119172.rc611716679@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc611244641@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc611244641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611716679
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/trafficserver.nix b/nixos/modules/services/web-servers/trafficserver.nix
> @@ -0,0 +1,317 @@
> [...]
> +        });
> +    };
> +
> +    records = mkOption {
> +      type = with types;
> +        let valueType = oneOf [ int float str (attrsOf valueType) ];
> +        in
> +        attrsOf valueType // {

`services.trafficserver.records` is an attribute set that can be nested any levels deep, and therefore has to be defined recursively. So it's not possible to get rid of the assignment to `valueType` because it needs a way to reference itself. This uses a pattern similar to how the JSON type is defined in nixpkgs. https://github.com/NixOS/nixpkgs/blob/ec2157bc327f1b8843f4020cafa8cefc8b99cf1f/pkgs/pkgs-lib/formats.nix#L27-L38

I tried making the type definition slightly more simpler with the recent commit.
