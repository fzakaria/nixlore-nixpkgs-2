From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_smartmon: init at 1.0.1
Date: Sat, 16 Jul 2022 17:46:04 +0000
Message-ID: <181162.rc922704263@nixpkgs.nixlore.dev>
In-Reply-To: <181162.patch.7a5b32624216@nixpkgs.nixlore.dev>
References: <181162@nixpkgs.nixlore.dev> <181162.patch.7a5b32624216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181162#discussion_r922704263
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/smartmon.nix b/pkgs/servers/monitoring/nagios/plugins/smartmon.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo   = "check_smartmon";
> +    rev    = "07b14b8eae3c0f2f6193eca5c208708422cfff32";
> +    sha256 = "18120zi0xr1vwza80n8gcjciklk7jgg7w4cnghnnbxrcirv33fih";
> +  };
> +
> +  buildInputs = [ (python2.withPackages (pp: [ pp.psutil ]))
> +                  smartmontools
> +                ];

```suggestion
  buildInputs = [ 
    (python2.withPackages (pp: [ pp.psutil ]))
    smartmontools
  ];
```

Remembering that Python 2 is unsupported. If you can provide some Python 3 replacement for this, it will be way more easily accepted.
