From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Tue, 16 Nov 2021 12:17:45 +0000
Message-ID: <145296.rc750212957@nixpkgs.nixlore.dev>
In-Reply-To: <145296.rc749375753@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.rc749375753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r750212957
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,104 @@
> [...]
> +       => 1
> +       maintainersLength pkgs.bar
> +       => 0
> +       maintainersLength {}
> +       => error: listMaintainers must receive a package
> +  */
> +  maintainersLength = p:
> +    length (listMaintainers p);

The idea is to use `hasMaintainer` outside, firstly I've used that on `listOrphans` but I thought I could use that to list packages that don't have x maintainers for free.
