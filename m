From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todo: init at 2.4
Date: Mon, 28 Mar 2022 13:32:59 +0000
Message-ID: <164045.rc836435163@nixpkgs.nixlore.dev>
In-Reply-To: <164045.patch.89534942b4c0@nixpkgs.nixlore.dev>
References: <164045@nixpkgs.nixlore.dev> <164045.patch.89534942b4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164045#discussion_r836435163
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/todo/default.nix b/pkgs/tools/misc/todo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  cargoSha256 = "82xB+9kiLBwCE6yC3tlmgzJJgA1cMDq6Mjc48GBZ9B8=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +

It looks like the binary gets installed as `todo-bin`, which is a bit inconsistent with other packages:
```suggestion
  preFixup = ''
    mv $out/bin/todo-bin $out/bin/todo
  '';
