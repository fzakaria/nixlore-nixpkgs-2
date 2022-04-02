From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Sat, 02 Apr 2022 18:23:50 +0000
Message-ID: <166334.rc841104938@nixpkgs.nixlore.dev>
In-Reply-To: <166334.rc840951661@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.rc840951661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r841104938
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

@kevincox what does this break (concrete real-world examples)? Git works and if you have SSH installed cloning via SSH works too. IMO that's how it should be. If there are enough relevant use-cases we could also add a wrapped Git to `all-packages.nix`. (((And if we would decide against this we should at least have an unwrapped Git, IMO)))
