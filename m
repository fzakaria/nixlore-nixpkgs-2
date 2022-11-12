From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pybind11: don't build tests if cross compiling
Date: Sat, 12 Nov 2022 17:52:28 +0000
Message-ID: <200845.c1312538010@nixpkgs.nixlore.dev>
In-Reply-To: <200845@nixpkgs.nixlore.dev>
References: <200845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200845#issuecomment-1312538010
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following hook works to make `BUILD_TESTING` conditional on `doInstallCheck` (which is the correct variable for Python packages), if you want to go that route:
```
preConfigure = ''
  if [ -n "$doInstallCheck" ]; then
    cmakeFlagsArray+=("-DBUILD_TESTING=ON")
  fi
'';
```
