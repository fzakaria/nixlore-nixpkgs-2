From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Fri, 28 Jul 2023 14:40:49 +0000
Message-ID: <242453.rc1277638525@nixpkgs.nixlore.dev>
In-Reply-To: <242453.rc1271391048@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev> <242453.rc1271391048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#discussion_r1277638525
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/iproute2.nix b/nixos/modules/config/iproute2.nix
> @@ -18,15 +26,14 @@ in
> [...]
> -    environment.etc."iproute2/nl_protos"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/nl_protos";   };
> -    environment.etc."iproute2/rt_dsfield"  = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_dsfield";  };
> -    environment.etc."iproute2/rt_protos"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_protos";   };
> -    environment.etc."iproute2/rt_realms"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_realms";   };
> -    environment.etc."iproute2/rt_scopes"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_scopes";   };
> -    environment.etc."iproute2/rt_tables"   = { mode = "0644"; text = (fileContents "${pkgs.iproute2}/etc/iproute2/rt_tables")
> -                                                                   + (optionalString (cfg.rttablesExtraConfig != "") "\n\n${cfg.rttablesExtraConfig}"); };
> +    environment.etc."iproute2/bpf_pinning" = { mode = "0644"; source = "${iproute_etc}/bpf_pinning"; };

I don't think so, no. From my testing
```nix
    environment.etc."iproute2/rt_tables"   = { mode = "0644"; source = rt_tables;                    };
    environment.etc."iproute2"   = { mode = "0644"; source = "${iproute_etc}/*";                     };
```
result in a collision where (at least in my case) the rt_tables from the iproute2 package will win over the custom rt_tables. 

Tho in theory it would also be possible to create a derivation for `/etc/iproute2` linking to everything but rt_tables.

But what we could do, is:

```nix

let
  etc_iproute2 = pkgs.stdenv.mkDerivation {
    name = "etc-iproute2";
    src = pkgs.iproute2;
    buildPhase = ''
      mkdir $out
      ln -s $src/etc/iproute2/* $out/
      rm -f $out/rt_tables
      echo ${lib.escapeShellArg cfg.rttablesExtraConfig} | cat $src/etc/iproute2/rt_tables - > $out/rt_tables
    '';
  };
in {
  # [...]
  config.environment.etc."iproute2".source = mkIf cfg.enable etc_iproute2;
};
```

I personally like that approach, because we won't need manual adjustments in the nix code when new files in `/etc/iproute2` appear.
