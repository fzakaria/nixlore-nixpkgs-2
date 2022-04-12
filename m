From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Tue, 12 Apr 2022 18:31:22 +0000
Message-ID: <166334.rc848752922@nixpkgs.nixlore.dev>
In-Reply-To: <166334.rc847284176@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.rc847284176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r848752922
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -27,7 +27,7 @@ assert svnSupport -> perlSupport;
>  let
>    version = "2.35.1";
>    svn = subversionClient.override { perlBindings = perlSupport; };
> -
> +  isFull = svnSupport && guiSupport && sendEmailSupport;

> Overwriting packages to null is an anti pattern

This is a personal opinion, unless it's documented somewhere (with consensus).
It's not ideal but so is the whole package customization situation.

> If you don't like the null package pattern then a `withSsh` sounds good.

Also sounds good to me.
