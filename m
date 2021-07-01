From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] change various expressions to use pname and version
Date: Thu, 01 Jul 2021 21:05:52 +0000
Message-ID: <128843.rc662591713@nixpkgs.nixlore.dev>
In-Reply-To: <128843.patch.d8a87e89e714@nixpkgs.nixlore.dev>
References: <128843@nixpkgs.nixlore.dev> <128843.patch.d8a87e89e714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128843#discussion_r662591713
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/4.9.nix b/pkgs/applications/version-management/mercurial/4.9.nix
> @@ -1,21 +1,19 @@
> [...]
>  
>  let
>    inherit (python2Packages) docutils hg-git dulwich python;
>  
> -in python2Packages.buildPythonApplication {
> +in python2Packages.buildPythonApplication rec {
> +  pname = "mercurial";
> +  version = "4.9.1";

According to official page, Mercurial 5.2 accepts Python 3.

Just a reminder.
