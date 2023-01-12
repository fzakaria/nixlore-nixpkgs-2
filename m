From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-beta: 5.0-17269 -> 5.0-17995
Date: Thu, 12 Jan 2023 22:36:47 +0000
Message-ID: <210428.c1381070296@nixpkgs.nixlore.dev>
In-Reply-To: <210428@nixpkgs.nixlore.dev>
References: <210428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210428#issuecomment-1381070296
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at Dolphin `CMakeLists.txt`:
```cmake
pkg_check_modules(MINIZIP minizip-ng>=3.0.0)
```

If I replace it with:
```cmake
pkg_check_modules(MINIZIP minizip>=3.0.0)
```

Then it is successfully found.

I think the issue is Nixpkgs' `minizip-ng`, then?
