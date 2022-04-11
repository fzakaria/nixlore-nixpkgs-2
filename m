From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Mon, 11 Apr 2022 09:30:50 +0000
Message-ID: <166334.rc847128152@nixpkgs.nixlore.dev>
In-Reply-To: <166334.rc840951661@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.rc840951661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r847128152
X-GitHub-Login: SuperSandro2000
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

I made the patch conditional for now because I don't want to deal with the implications of wrapping the git binary.
