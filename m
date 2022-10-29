From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Sat, 29 Oct 2022 15:30:42 +0000
Message-ID: <179406.c1295872549@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1295872549
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason all of a sudden cmake is deciding to alter the rpath in the install phase, leading to the final `libgdal.so` being unable to find its `libmariadb.so`/`libmysqlclient.so` (getting confused by symlinks?).

```
-- Set runtime path of "/nix/store/5l0phi9h0bcfi7b37b50ljc3xwxma7r2-gdal-3.5.2/lib/libgdal.so.31.0.2" to ""
```

edit: `-DCMAKE_SKIP_BUILD_RPATH=ON` appears to deal with it :shrug:
