From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sat, 16 Sep 2023 16:58:44 +0000
Message-ID: <253004.rc1327983909@nixpkgs.nixlore.dev>
In-Reply-To: <253004.patch.6f66321bf79e@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.patch.6f66321bf79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1327983909
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schemainspect/default.nix b/pkgs/development/python-modules/schemainspect/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = pname;
> +    rev = "066262d6fb4668f874925305a0b7dbb3ac866882";
> +    hash = "sha256-SYpQQhlvexNc/xEgSIk8L8J+Ta+3OZycGLeZGQ6DWzk=";
> +  };
> +
> +  patches = [
> +    ./sql_import.patch
> +  ];

```suggestion
  # enable PEP-517
  postPatch = ''
    cat <<"EOF" >> pyproject.toml
    [build-system]
    requires = ["poetry-core>=1.0.0"]
    build-backend = "poetry.core.masonry.api"
    EOF
  '';
```
