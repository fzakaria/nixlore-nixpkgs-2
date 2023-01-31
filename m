From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Tue, 31 Jan 2023 10:58:41 +0000
Message-ID: <213397.rc1091766510@nixpkgs.nixlore.dev>
In-Reply-To: <213397@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1091766510
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/coq-lsp/default.nix b/pkgs/development/tools/language-servers/coq-lsp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.1.3+v8.16";
> +
> +  duneVersion = "3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ejgallego/coq-lsp/releases/download/${version}/coq-lsp-${lib.replaceStrings [ "+" ] [ "." ] version}.tbz";
> +    hash = "sha256-1tWJrhhFPZJRtCUN9Q5Zz8hyVN4ORzThPFvKBqsUzuU=";
> +  };

We could use `fetchFromGitHub` on a specific tag (without `+v.something`) and trust that the Nix-provided version of Coq will remain constant in the versioned attr (eg. `coq_8_16`). If I understand correctly, assuming a specific version in a source bundle would break whenever the default `coq` attribute is updated.
