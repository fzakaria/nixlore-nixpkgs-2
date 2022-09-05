From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darknet: init at 2022-05-05
Date: Mon, 05 Sep 2022 13:31:18 +0000
Message-ID: <170794.rc962911826@nixpkgs.nixlore.dev>
In-Reply-To: <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
References: <170794@nixpkgs.nixlore.dev> <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170794#discussion_r962911826
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/darknet/remove-default-flags.patch b/pkgs/misc/darknet/remove-default-flags.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -1,8 +1,3 @@
> +-GPU=0
> +-CUDNN=0
> +-OPENCV=0
> +-OPENMP=0
> +-DEBUG=0

Is this patch really necessary? From my testing:

```
~/tmp
❯ cat Makefile
TEST=0

test:
	@echo $(TEST)

~/tmp
❯ make test
0

~/tmp
❯ make test TEST=1
1
```
