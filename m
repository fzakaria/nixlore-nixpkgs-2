From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Tue, 21 Jul 2020 18:36:13 +0000
Message-ID: <92997.c662035835@nixpkgs.nixlore.dev>
In-Reply-To: <92997@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#issuecomment-662035835
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed the latest commit with nixpkgs-review and the examples build and run fine. The Python module is built fine, but it doesn't appear to Python. I believe this is because `python` should be moved to `propagatedBuildInputs` so `toPythonModule` picks the module up.

After doing `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 92997 -p python38Packages.pyrealsense2"`, you should be able to print out any attached RealSense devices using the examples with `results/python38Packages.pyrealsense2/bin/rs-enumerate-devices` or with Python using `python3 -c 'import pyrealsense2 as rs; print(list(rs.context().query_devices()))'` (if there are no attached devices but it otherwise worked correctly, it will just print an empty list `[]`).
