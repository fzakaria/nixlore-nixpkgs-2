From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diagrams: init at 0.12.0
Date: Thu, 28 May 2020 21:49:36 +0000
Message-ID: <89127.rc432143718@nixpkgs.nixlore.dev>
In-Reply-To: <89127.patch.af0480d7c715@nixpkgs.nixlore.dev>
References: <89127@nixpkgs.nixlore.dev> <89127.patch.af0480d7c715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89127#discussion_r432143718
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphviz/hardcode-graphviz-path.patch b/pkgs/development/python-modules/graphviz/hardcode-graphviz-path.patch
> @@ -67,26 +59,18 @@ index 7ec12f7..2e8550d 100644
> [...]
>                                     stdout=subprocess.PIPE,
>                                     stderr=subprocess.STDOUT,
>                                     startupinfo=mocker.ANY)
> -@@ -211,7 +214,7 @@ def test_version_mocked(mocker, Popen):
> +@@ -269,7 +270,7 @@ def test_version_mocked(mocker, Popen, stdout, expected):  # noqa: N803
>   
> -     assert version() == (1, 2, 3)
> +     assert version() == expected

some of these patch changes seem like they should be upstreamed, did you want to open a PR against them and then just use `fetchpatch` to bring in those changes?

The nix-specific changes should stay in nixpkgs though.
