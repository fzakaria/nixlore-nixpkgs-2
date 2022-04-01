From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Fri, 01 Apr 2022 22:21:16 +0000
Message-ID: <166334.rc840951661@nixpkgs.nixlore.dev>
In-Reply-To: <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r840951661
X-GitHub-Login: kevincox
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

This breaks cloning ssh repos. I don't think we should do this. I think we should rethink the possible solutions and go though an RFC before breaking tons of problems to work around a problem in Nix.
