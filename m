From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 18 Jun 2023 22:01:16 +0000
Message-ID: <225503.rc1233390145@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1161991858@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1161991858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1233390145
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -73,6 +225,11 @@ let
>            fi
>          '';
>        };
> +
> +      # tlshell is a GUI for tlmgr, which cannot be used in the Nix store

We don't have to use `config.guess` from `bin.core`, it is already included in `texlive.infra` (in the `tlpkg/installer` subdirectory, which is currently excluded). With this directory  and an empty texlive.tlpdb (`postBuild = "touch $out/texlive.tlpdb"` for tlpkg in combine), `tlmgr init-usertree` as well as `tlmgr --usermode` appear to work fine.

I'm not sure we should bother creating an accurate `texlive.tlpdb` file, as it's close to useless anyway -- I can't think of any other uses than „correctly listing the installed software“.  If we want to do it anyway, just extracting the tlpobj files from the tarballs into the individual packages and concatenating these when combining is probably the only  reasonable way to obtain an accurate tlpdb. The 10MB additional space use for texlive-full should be negligible.
