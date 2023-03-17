From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Fri, 17 Mar 2023 12:06:15 +0000
Message-ID: <219825.rc1140149005@nixpkgs.nixlore.dev>
In-Reply-To: <219825.rc1140098946@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.rc1140098946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1140149005
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -2,7 +2,7 @@
>  , buildGoModule
>  , fetchFromGitHub
>  , installShellFiles
> -, k3sVersion ? null
> +, k3sVersion ? "1.25.6-k3s1"

> my policy so far when updating (previously) has been to just run the upstream container for k3d version X and grab the value they have and use that

If the source version can be referenced, this information can be used for the update script, so the bot can properly file a PR for this package, and upgrade workflow for maintainers can be to just review/approve the PR (using nixpkgs-review). Extra work only being necessary when update script breaks. With added bonus of making the update process explicit.
