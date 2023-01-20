From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raft-canonical: 0.11.2 -> 0.16.0
Date: Fri, 20 Jan 2023 12:21:49 +0000
Message-ID: <210798.rc1082445909@nixpkgs.nixlore.dev>
In-Reply-To: <210798.patch.5c10d2c46218@nixpkgs.nixlore.dev>
References: <210798@nixpkgs.nixlore.dev> <210798.patch.5c10d2c46218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210798#discussion_r1082445909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raft-canonical/default.nix b/pkgs/development/libraries/raft-canonical/default.nix
> @@ -2,27 +2,32 @@
> [...]
> +
> +  # Error: test/unit/test_uv_fs.c:51: assertion failed: _rv == RAFT_NOTFOUND (18 == 19)
> +  # Error: child killed by signal 6 (Aborted)
> +  postPatch = if stdenv.isx86_64 then ''
> +    substituteInPlace test/unit/test_uv_fs.c --replace \
> +      "TEST(UvFsCheckDir, doesNotExist, DirSetUp, DirTearDown, 0, NULL)" \
> +      "TEST(UvFsCheckDir, doesNotExist, DirSetUp, DirTearDown, MUNIT_TEST_OPTION_TODO, NULL)"
> +  '' else "";

```suggestion
  postPatch = lib.optionalString stdenv.isx86_64 ''
    substituteInPlace test/unit/test_uv_fs.c --replace \
      "TEST(UvFsCheckDir, doesNotExist, DirSetUp, DirTearDown, 0, NULL)" \
      "TEST(UvFsCheckDir, doesNotExist, DirSetUp, DirTearDown, MUNIT_TEST_OPTION_TODO, NULL)"
  '';
```
