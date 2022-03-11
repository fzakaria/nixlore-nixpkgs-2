From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Fri, 11 Mar 2022 01:39:55 +0000
Message-ID: <163352.rc824319053@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r824319053
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    year = lib.head (lib.splitVersion version);
> +  in fetchzip {
> +    url = "https://downloadirpf.receita.fazenda.gov.br/irpf/${year}/irpf/arquivos/IRPF${version}.zip";
> +    sha256 = "0h8f51ilvg7m6hlx0y5mpxhac90p32ksbrffw0hxdqbilgjz1s68";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
> +  buildInputs = [ unzip ];

```suggestion
  nativeBuildInputs = [ makeWrapper copyDesktopItems unzip ];
```
