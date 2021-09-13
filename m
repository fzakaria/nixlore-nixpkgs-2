From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Mon, 13 Sep 2021 07:42:58 +0000
Message-ID: <137555.rc707081850@nixpkgs.nixlore.dev>
In-Reply-To: <137555.rc707081330@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev> <137555.rc707081330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#discussion_r707081850
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rchitect
> +    six
> +  ];
> +
> +  pythonImportsCheck = [ "radian" ];
> +
> +  meta = with lib; {
> +    description = "A 21 century R console.";

does this also need R at runtime? if so, you will likely need to patch the source so that it references a valid path, just having R available at build time won't mean it will be available at run time.
