From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback-machine-archiver: init at 1.9.1
Date: Mon, 09 May 2022 13:55:59 +0000
Message-ID: <171981.rc868043619@nixpkgs.nixlore.dev>
In-Reply-To: <171981.patch.9ec90a2d9321@nixpkgs.nixlore.dev>
References: <171981@nixpkgs.nixlore.dev> <171981.patch.9ec90a2d9321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171981#discussion_r868043619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayback-machine-archiver/default.nix b/pkgs/tools/misc/wayback-machine-archiver/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "wayback-machine-archiver";
> +    rev = "v${version}";
> +    sha256 = "0dnnqx507gpj8wsx6f2ivfmha969ydayiqsvxh23p9qcixw9257x";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ pypandoc ];
> +  propagatedBuildInputs = with python3.pkgs; [ requests ];
> +  checkInputs = with python3.pkgs; [ pytest pytest-runner requests-mock ];

```suggestion
  checkInputs = with python3.pkgs; [ pytestCheckHook requests-mock ];
```
