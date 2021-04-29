From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopencl: enable package build for macOS
Date: Thu, 29 Apr 2021 07:44:41 +0000
Message-ID: <99921.c829013333@nixpkgs.nixlore.dev>
In-Reply-To: <99921@nixpkgs.nixlore.dev>
References: <99921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99921#issuecomment-829013333
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Fixed the ofborg eval error, which was due to the use of the alias `libGL_driver = mesa.drivers` (see [here](https://github.com/NixOS/nixpkgs/blob/ae96c292c0ead2fdabb6abc631cf3c869f4de3d6/pkgs/top-level/aliases.nix#L379)). There was a slight complication in just adding `mesa` driver as the function definition directly; there is a python package named `mesa`, so the driver `mesa` library was inaccessible due to name shadowing. I had to pass the mesa driver in through `callPackage` in the python modules top-level.

Tested on macOS 11.3 with the test mentioned in the PR description. The demo runs successfully with the expected output.

Thanks @rb2k for the suggestion on removing the alias reference.
