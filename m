From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: add identicons support
Date: Sun, 22 Dec 2024 05:19:05 +0000
Message-ID: <150487.c2558335645@nixpkgs.nixlore.dev>
In-Reply-To: <150487@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487#issuecomment-2558335645
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I fixed everything, please have another look.

I think I was wrong about `qt-jdenticon` was working both for Qt5 and Qt6. `0.2.*` was made for Qt5 but I was actually using `0.3.0` that is made to work with Qt6, with newer Nheko. So I didn’t add the package to `qt5-packages.nix`, I assume it won’t work judging by CMake configuration file which only mentions Qt6. But I added the package to `qt6-packages.nix` (removed from `all-packages.nix`).

- So now it’s 0.3.0 version instead of 0.2.1
- I made separate commits for adding `qt-jdenticon` package and using the package for Nheko
- Applied new `nixfmt`
- Tested that the library package builds like this: `nix-build -E 'with import ./. {}; qt6Packages.qt-jdenticon'`
- And built Nheko like this: `nix-build -E 'with import ./. { config.permittedInsecurePackages=["olm-3.2.16"]; }; nheko'` and tested that jdenticons are rendered properly: ![2024-12-22 07-06-14](https://github.com/user-attachments/assets/d54b6c6d-86ee-4ccd-a863-b46d964e3025)
