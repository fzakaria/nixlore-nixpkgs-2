From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 16 Apr 2023 22:00:49 +0000
Message-ID: <225503.rc1168037811@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1168037811
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -144,6 +293,72 @@ let
> [...]
> +          # metadata for texlive.combine
> +          passthru = {
> +            inherit pname version;
> +            tlType = "bin";
> +          };
> +          # shebang interpreters
> +          # TODO: package SNOBOL4
> +          buildInputs = [ bash perl python3 bin.luatex ruby tk ];

Sad realisation: if I don't substitute, then building `texlive.combined.scheme-infraonly` forces me to compile `bin.core-big`. Not an acceptable behaviour. I'll need to peer at the file extensions in `texlive.tlpdb` and save them in `tlpdb.nix`, in some form (`binfilesExts`??). Then `tests.texlive.shebangs` will verify that we pulled all build inputs successfully.
