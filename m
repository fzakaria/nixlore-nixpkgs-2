From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Tue, 12 Apr 2022 14:08:29 +0000
Message-ID: <166334.rc848482862@nixpkgs.nixlore.dev>
In-Reply-To: <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r848482862
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -18,6 +18,7 @@
>  , withLibsecret ? false
>  , pkg-config, glib, libsecret
>  , gzip # needed at runtime by gitweb.cgi
> +, hardcodeSsh ? false

I'm not a huge fan of the unusual naming but I understand that you want to indicate that ssh is still available if the binary is in `$PATH`. So I won't block on this.
