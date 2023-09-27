From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Wed, 27 Sep 2023 00:22:52 +0000
Message-ID: <256407.rc1337899157@nixpkgs.nixlore.dev>
In-Reply-To: <256407.patch.57de6a855001@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.patch.57de6a855001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1337899157
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -5,6 +5,34 @@ with lib;
> [...]
> +      __structuredAttrs = true;
> +      nativeBuildInputs = [ pkgs.remarshal pkgs.jq ];
> +    })
> +    ''
> +      cat "$NIX_ATTRS_JSON_FILE" \
> +        | jq '${concatMapStringsSep " + " (key: ''."${key}"'') (attrNames orderedSections)}' \
> +        | json2toml /dev/stdin "$out"
> +    '';

It's generally brittle to interpolate strings, escaping can get messed up. Instead I recommend an approach like this:

```nix
  motdConf = pkgs.runCommand "motd.conf"
    {
      __structuredAttrs = true;
      inherit (cfg) settings order;
      nativeBuildInputs = [ pkgs.remarshal pkgs.jq ];
    }
    ''
      jq '.settings as $settings
          | .order
          | map({ key: "\(.)", value: $settings."\(.)" })
          | from_entries' "$NIX_ATTRS_JSON_FILE" \
        | json2toml /dev/stdin "$out"
    '';
```

No string interpolation -> no escaping problems :)
