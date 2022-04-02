From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Sat, 02 Apr 2022 18:56:26 +0000
Message-ID: <166334.rc841108102@nixpkgs.nixlore.dev>
In-Reply-To: <166334.rc840951661@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.rc840951661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r841108102
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -48,22 +48,14 @@ stdenv.mkDerivation {
> [...]
>      ./docbook2texi.patch
>      ./git-sh-i18n.patch
> -    ./ssh-path.patch
>      ./git-send-email-honor-PATH.patch
>      ./installCheck-path.patch
>    ];
>  
>    postPatch = ''

> The key phrase is "if you have SSH installed".

Yes, and my point is that this should be the intended behaviour (SSH is a completely optional run time dependency and there are multiple SSH client packages available (plus different versions and configurations)).

> I think a wrapped package for gitFull would be acceptable.

That sounds fair to me.
