From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Sun, 18 Sep 2022 15:43:20 +0000
Message-ID: <191729.rc973739625@nixpkgs.nixlore.dev>
In-Reply-To: <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r973739625
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  preConfigure = ''
> +    substituteInPlace configure --replace \
> +      'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
> +    substituteInPlace configure --replace \
> +      'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
> +    substituteInPlace configure --replace \
> +      /usr /no-such-path

Why was this done? If there arent any errors when the path doesn't exist, we might as well leave it at `/usr`.
