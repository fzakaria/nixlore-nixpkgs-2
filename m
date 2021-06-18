From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] linkerd: 2020-05-01 -> edge-21.6.2
Date: Fri, 18 Jun 2021 02:20:39 +0000
Message-ID: <127154.rc654097641@nixpkgs.nixlore.dev>
In-Reply-To: <127154.rc654096831@nixpkgs.nixlore.dev>
References: <127154@nixpkgs.nixlore.dev> <127154.rc654096831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127154#discussion_r654097641
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
> @@ -1,27 +1,71 @@
> [...]
> +      rev = "${channel}-${version}";
> +      inherit sha256;
> +    };
> +
> +    subPackages = [ "cli" ];
> +    runVend = true;
> +
> +    preBuild = ''

- https://github.com/jtojnar/nixpkgs-hammering/blob/3f5535af130c1e39fbf5eb8f1bb953fbf908fd26/explanations/no-flags-array.md
- https://github.com/NixOS/nixpkgs/issues/112054
