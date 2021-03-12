From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 00:12:11 +0000
Message-ID: <116005.rc592820029@nixpkgs.nixlore.dev>
In-Reply-To: <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r592820029
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A handy tool to trash your metadata";
> +    homepage = "https://0xacab.org/jvoisin/mat2";
> +    changelog = "https://0xacab.org/jvoisin/mat2/-/blob/${version}/CHANGELOG.md";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ dotlambda ];

At least when bubblewrap/sandboxing is used, this only works on unix.
```suggestion
    maintainers = with maintainers; [ dotlambda ];
    platforms = platforms.unix;
```
