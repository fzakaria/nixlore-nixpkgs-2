From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: change generator "name" to "pname" & "version"
Date: Mon, 14 Jun 2021 19:54:47 +0000
Message-ID: <126372.rc651234394@nixpkgs.nixlore.dev>
In-Reply-To: <126372.rc651126127@nixpkgs.nixlore.dev>
References: <126372@nixpkgs.nixlore.dev> <126372.rc651126127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126372#discussion_r651234394
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
> @@ -73,8 +74,13 @@
>          next;
>      }
>  
> +    # split by first occurence of only numbers and dots surrounded by hyphens or end of line
> +    my ($name, $version) = split(/(-[\.0-9]+(?:$|-(?:.+)))/, $pkgName, 2);

i did that on purpose. thought that this prevents some PRs, because it will look bad. But I am fine in changing this.
