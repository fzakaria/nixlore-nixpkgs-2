From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback-machine-archiver: init at 1.9.1
Date: Fri, 03 Jun 2022 08:26:15 +0000
Message-ID: <171981.rc888735277@nixpkgs.nixlore.dev>
In-Reply-To: <171981.rc868043619@nixpkgs.nixlore.dev>
References: <171981@nixpkgs.nixlore.dev> <171981.rc868043619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171981#discussion_r888735277
X-GitHub-Login: D4ndellion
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

1. This doesn't work

2. Upstream tests by just running pytest -vv so I did that when the hook failed.

If you have any comments that apply to this PR and isn't just general linting advice, feel free to suggest more changes.
I haven't looked much into why it's failing
