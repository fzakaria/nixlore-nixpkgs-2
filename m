From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Tue, 12 Apr 2022 14:09:31 +0000
Message-ID: <166334.rc848484060@nixpkgs.nixlore.dev>
In-Reply-To: <166334.rc848482862@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.rc848482862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r848484060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -18,6 +18,7 @@
>  , withLibsecret ? false
>  , pkg-config, glib, libsecret
>  , gzip # needed at runtime by gitweb.cgi
> +, hardcodeSsh ? false

Yeah, `sshSupport` or `withSsh` does not really fit because you can use ssh remotes just fine when this is false. If someone knows a better name let me know.
