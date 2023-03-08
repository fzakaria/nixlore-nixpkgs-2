From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Wed, 08 Mar 2023 11:30:35 +0000
Message-ID: <203433.rc1129291331@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1129291331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      -e '/chemical\/x-ncbi-asn1-spec\t.*/d' \
> +      -e '/chemical\/x-pdb\t.*/d' \
> +      -e 's/image\/vnd.globalgraphics.pgb\t.*/image\/vnd.globalgraphics.pgb\t\t\tpgb;/g' \
> +      -e '/image\/x-jg\t.*/d' \
> +      -e '/audio\/x-gsm\t.*/d' \
> +      -e '/text\/x-csh\t.*/d' \
> +      -e '/text\/x-sh\t.*/d' \
> +      -e 's/text\/x-tcl\t.*/text\/x-tcl\t\t\t\t\ttk;/g'

Please do this with some kind of script like awk or similar. Otherwise this will be a maintenance nightmare.
