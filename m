From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 22 Jul 2023 13:29:47 +0000
Message-ID: <244326.rc1271296596@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1271286263@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1271286263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271296596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/default.nix b/pkgs/applications/misc/rtfm/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  preBuild = ''
> +    tar -xf ${crystal-docs} && mv crystal-${crystal_doc_version}-docs/ crystal-docs/
> +
> +    ln -s ${gtk-docs} gtk-docs
> +  '';
> +
> +  meta = with lib; {

Just set the platforms the software you're trying to add supports, then the CI will test on these architectures.
