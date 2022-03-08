From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 19:05:03 +0000
Message-ID: <163352.rc821979893@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r821979893
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +in
> +stdenvNoCC.mkDerivation rec {
> +  pname = "irpf";
> +  version = "2.22.1.0";
> +
> +  src = fetchzip rec {
> +    url = "https://downloadirpf.receita.fazenda.gov.br/irpf/${year}/irpf/arquivos/IRPF${year}-1.0.zip";

```suggestion
  src = let
      year = lib.head (lib.splitVersion version);
  in fetchzip {
    url = "https://downloadirpf.receita.fazenda.gov.br/irpf/${year}/irpf/arquivos/IRPF${version}.zip";
```
