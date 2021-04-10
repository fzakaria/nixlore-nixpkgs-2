From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: init elixir_ls 0.7.0
Date: Sat, 10 Apr 2021 14:16:40 +0000
Message-ID: <118950.rc611050228@nixpkgs.nixlore.dev>
In-Reply-To: <118950.patch.5bd81e6d7ab8@nixpkgs.nixlore.dev>
References: <118950@nixpkgs.nixlore.dev> <118950.patch.5bd81e6d7ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118950#discussion_r611050228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elixir_ls.nix b/pkgs/development/beam-modules/elixir_ls.nix
> @@ -0,0 +1,69 @@
> [...]
> +    inherit src version;
> +    sha256 = "0r9x223imq4j9pn9niskyaybvk7jmq8dxcyzk7kwfsi128qig1a1";
> +  };
> +
> +in
> +
> +mixRelease {
> +  inherit pname version src mixDeps;

```suggestion
mixRelease rec {
  pname = "elixir-ls";
  version = "0.7.0";

  src = fetchFromGitHub {
    owner = "elixir-lsp";
    repo = "elixir-ls";
    rev = "v{version}";
    sha256 = "0d0hqc35hfjkpm88vz21mnm2a9rxiqfrdi83whhhh6d2ba216b7s";
    fetchSubmodules = true;
  };
  
  mixDeps = fetchMixDeps {
    pname = "mix-deps-${pname}";
    inherit src version;
    sha256 = "0r9x223imq4j9pn9niskyaybvk7jmq8dxcyzk7kwfsi128qig1a1";
  };
```
