From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Mon, 11 Apr 2022 12:43:26 +0000
Message-ID: <166334.rc847284176@nixpkgs.nixlore.dev>
In-Reply-To: <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r847284176
X-GitHub-Login: kevincox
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

Can we have a separate value here? This seems like a hack. Like why not `pythonSupport`?

I think the best option is to use the presence of the openssh package as the flag.
