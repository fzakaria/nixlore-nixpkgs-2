From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: init at 3.11.2
Date: Wed, 17 May 2023 20:04:23 +0000
Message-ID: <232485.rc1196998740@nixpkgs.nixlore.dev>
In-Reply-To: <232485.patch.0f1dcf110409@nixpkgs.nixlore.dev>
References: <232485@nixpkgs.nixlore.dev> <232485.patch.0f1dcf110409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232485#discussion_r1196998740
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goose/default.nix b/pkgs/tools/misc/goose/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "-X main.gooseVersion=${version}"
> +  ];
> +
> +  checkFlags = [ "-skip=${lib.concatStringsSep "|" [
> +    # these also require a docker daemon
> +    "TestClickUpDown"
> +    "TestClickHouseFirstThree"
> +  ]}" ];

```suggestion
  checkFlags = [
    # these also require a docker daemon
    "-skip=TestClickUpDown|TestClickHouseFirstThree"
  ];
```
