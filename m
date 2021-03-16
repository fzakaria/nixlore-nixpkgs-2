From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:35:48 +0000
Message-ID: <116493.rc595127087@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594960876@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594960876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595127087
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/vfs-sftp/default.nix b/pkgs/applications/video/kodi-packages/vfs-sftp/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "${version}-${rel}";
> +    sha256 = "06w74sh8yagrrp7a7rjaz3xrh1j3wdqald9c4b72c33gpk5997dk";
> +  };
> +
> +  meta = with lib; {
> +    description = "SFTP Virtual Filesystem add-on for Kodi";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

In theory it should not. Binary plugins are available for specific systems. In practice we only ship `kodi` for `linux` so that would work... but I think it is better flexibility to keep it open and specified per binary plugin. Will leave that as is.
