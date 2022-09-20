From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Tue, 20 Sep 2022 13:39:10 +0000
Message-ID: <191729.rc975378365@nixpkgs.nixlore.dev>
In-Reply-To: <191729.rc973739625@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.rc973739625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r975378365
X-GitHub-Login: tfmoraes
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

Removed this part. It compiles ok. This part exists since wxgtk29.
