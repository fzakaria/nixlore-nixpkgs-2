From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/looking-glass: init module
Date: Mon, 05 Jul 2021 20:09:07 +0000
Message-ID: <129282.rc664112034@nixpkgs.nixlore.dev>
In-Reply-To: <129282@nixpkgs.nixlore.dev>
References: <129282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129282#discussion_r664112034
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass.nix b/nixos/modules/programs/looking-glass.nix
> @@ -0,0 +1,401 @@
> [...]
> +          description = "Enable cursor warping";
> +          default = null;
> +        };
> +      };
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.str;

```suggestion
      type = types.lines;
```

`types.str` does not support merging multiple definitions whereas `types.lines` does.
