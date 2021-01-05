From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Tue, 05 Jan 2021 08:45:40 +0000
Message-ID: <105877.rc551790522@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550751319@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550751319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r551790522
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +            url = "https://api.${domain}/repos/${owner}/${repo}/tarball/pull/${head pr}/head";
> +          } // optionalAttrs (args?sha256) { inherit sha256; });
> +        }] # default
> +        (fetchTarball {
> +          url = "https://${domain}/${owner}/${repo}/archive/${rev}.tar.gz";
> +            inherit name;
> +        });
> +        gitlab-fetch = fetchTarball ({

Note that these tarballs may also change:
> hash mismatch in file downloaded from 'https://gitlab.inria.fr/flocq/flocq/-/archive/flocq-3.3.1/flocq-flocq-3.3.1.tar.gz':
  wanted: sha256:0k1nfgiszmai5dihhpfa5mgq9rwigl0n38dw10jn79x89xbdpyh5
  got:    sha256:1mk8adhi5hrllsr0hamzk91vf2405sjr4lh5brg9201mcw11abkz
