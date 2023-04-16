From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: teach gen-deps.py script to update Cargo.lock
Date: Sun, 16 Apr 2023 20:38:58 +0000
Message-ID: <226379.rc1168016869@nixpkgs.nixlore.dev>
In-Reply-To: <226379.rc1167826155@nixpkgs.nixlore.dev>
References: <226379@nixpkgs.nixlore.dev> <226379.rc1167826155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226379#discussion_r1168016869
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/gen-deps.py b/pkgs/applications/version-management/sapling/gen-deps.py
> @@ -1,18 +1,47 @@
> [...]
> +).stdout.rstrip().splitlines()
> +
> +def updateCargoLock():
> +    with tempfile.TemporaryDirectory() as tempDir:
> +        tempDir = pathlib.Path(tempDir)
> +
> +        # NOTE(strager): We cannot use shutil.tree because it copies the
> +        # read-only permissions.

That solution felt nasty to me. Copying with the *correct* permissions seemed better than copying with the *wrong* permissions then fixing them.
