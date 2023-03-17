From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Fri, 17 Mar 2023 11:53:11 +0000
Message-ID: <219825.rc1140137024@nixpkgs.nixlore.dev>
In-Reply-To: <219825.rc1140098946@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.rc1140098946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1140137024
X-GitHub-Login: 06kellyjac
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

erm, yeah I guess we could use that but there's no guarantee that k3d version X from 2023-03-17 works with new version of k3s version Y from 2023-04-20 for example

It also might give the false impression that k3d is using the k3s from nixpkgs when it's actually fetching a remote container image
