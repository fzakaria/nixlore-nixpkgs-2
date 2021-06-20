From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librealsense (and related python packages) unsupported on aarch64
Date: Sun, 20 Jun 2021 10:44:59 +0000
Message-ID: <127363.c864534228@nixpkgs.nixlore.dev>
In-Reply-To: <127363@nixpkgs.nixlore.dev>
References: <127363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127363#issuecomment-864534228
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the build of `librealsense` on aarch64-darwin and aarch64-linux in PR https://github.com/NixOS/nixpkgs/pull/127547

* `pyrealsense2WithCuda` will not work on aarch64 unless somebody fixes the build of `cudatoolkit` package on aarch64
* `pyrealsense2WithoutCuda` theoretically should work, but in reality the build of `scipy` which is a dependency fails on aarch64

Will you please open two new issues for `cudatoolkit` and `scipy` not available for aarch64? The build failures you see have nothing to do with librealsense.
