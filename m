From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 23:12:20 +0000
Message-ID: <222142.rc1144076652@nixpkgs.nixlore.dev>
In-Reply-To: <222142.rc1143064432@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.rc1143064432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1144076652
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -293,6 +293,9 @@ in (buildEnv {
>    # caches for it.
>    ''
>      if [[ -e "$out/bin/mtxrun" ]]; then

one a similar note, one could debate what the correct behaviour is when mtxrun (from bin.context) exists, but the neccessary support file mtxrun.lua from the context tlpkg does not. We could
- just not run the hook since mtxrun is broken
- fail the build as the user probably wants to use context if they included bin.context
- silently add context

The current version fails the build in this case, but maybe the first option would be better. But this also falls into "almost certainly no one will ever be impacted by this"-territory.
