From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Sun, 02 Mar 2025 01:40:36 +0000
Message-ID: <197885.c2692507265@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2692507265
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For migraphx there are python bindings that would be useful for ROCm support in [Frigate](https://frigate.video/).

This is [the code](https://github.com/ROCm/AMDMIGraphX/blob/develop/src/py/migraphx_py.cpp) that would need to be built and dropped into a `python` output on `rocmPackages.migraphx`. It can then be used as the `src` for a python package, which installs it below `$out/${python.sitePackages}`.

I'm knowledgable about the Python part of this journey, not so much about the ROCm end unfortunately.
