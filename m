From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 22 Jul 2023 12:37:44 +0000
Message-ID: <244326.rc1271291771@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1271286263@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1271286263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271291771
X-GitHub-Login: sund3RRR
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

Can i set `platforms = [ "i686-linux" "x86_64-linux" ];;` because i can't test on `aarch64` and `darwin`?
