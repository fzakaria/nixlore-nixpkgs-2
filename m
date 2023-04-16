From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: teach gen-deps.py script to update Cargo.lock
Date: Sun, 16 Apr 2023 11:01:46 +0000
Message-ID: <226379.rc1167826155@nixpkgs.nixlore.dev>
In-Reply-To: <226379.patch.15e799439be2@nixpkgs.nixlore.dev>
References: <226379@nixpkgs.nixlore.dev> <226379.patch.15e799439be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226379#discussion_r1167826155
X-GitHub-Login: nagy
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

Why are we not using `shutil.copytree` followed by a `chmod` on the directory? I have had success with this:
```python
def updateCargoLock():
    with tempfile.TemporaryDirectory() as tempDir:
        tempDir = pathlib.Path(tempDir)
        shutil.copytree(sourceDirectory, tempDir, dirs_exist_ok=True)
        os.chmod(tempDir / "eden" / "scm", 0o755)
        run(["cargo", "fetch"], check=True, cwd=tempDir / "eden" / "scm")
        shutil.copy(tempDir / "eden" / "scm" / "Cargo.lock", "Cargo.lock")
```
