From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: change generator "name" to "pname" & "version"
Date: Wed, 09 Jun 2021 14:31:31 +0000
Message-ID: <126372.rc648370130@nixpkgs.nixlore.dev>
In-Reply-To: <126372.rc648353134@nixpkgs.nixlore.dev>
References: <126372@nixpkgs.nixlore.dev> <126372.rc648353134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126372#discussion_r648370130
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
> @@ -73,8 +74,12 @@
>          next;
>      }
>  
> +    # split by last occuring minus
> +    my ($name, $version) = split(/-([^-]+)$/, $pkgName);

i updated the regex to match the last minus with a following number
