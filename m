From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst-fmt: init at unstable-2023-04-16
Date: Sun, 23 Apr 2023 22:58:08 +0000
Message-ID: <227322.rc1174666571@nixpkgs.nixlore.dev>
In-Reply-To: <227322.patch.f30c5b8c64d8@nixpkgs.nixlore.dev>
References: <227322@nixpkgs.nixlore.dev> <227322.patch.f30c5b8c64d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227322#discussion_r1174666571
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst-fmt/default.nix b/pkgs/tools/typesetting/typst-fmt/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    };
> +  };
> +
> +  postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  outputs = [ "out" ];

```suggestion
  checkFlags = [
    # test_eof is ignored upstream
    "--skip=rules::tests_typst_format::test_eof"
  ];
```
