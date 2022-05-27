From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: split documentation into separate outputs
Date: Fri, 27 May 2022 19:01:23 +0000
Message-ID: <173325.rc883910402@nixpkgs.nixlore.dev>
In-Reply-To: <173325.rc874739676@nixpkgs.nixlore.dev>
References: <173325@nixpkgs.nixlore.dev> <173325.rc874739676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173325#discussion_r883910402
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -81,6 +82,9 @@ EOF
>        ${lib.getBin buildPackages.zsh}/bin/zsh -c "zcompile $out/etc/zprofile"
>      ''}
>      mv $out/etc/zprofile $out/etc/zprofile_zwc_is_used
> +
> +    mkdir -p $out/share/doc/
> +    mv $out/share/zsh/htmldoc $out/share/doc/zsh-$version

Upstream build system puts them into completely wrong location, $prefix/share/zsh/htmlref.
