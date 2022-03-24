From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser.aarch64-linux broken due to pyqt5 not building the correct wheel
Date: Thu, 24 Mar 2022 09:18:45 +0000
Message-ID: <163589.c1077407188@nixpkgs.nixlore.dev>
In-Reply-To: <163589@nixpkgs.nixlore.dev>
References: <163589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163589#issuecomment-1077407188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the build to finish by manually unzipping the file `PyQt5-5.15.4-cp36-abi3-manylinux1_aarch64.whl` left behind by the failed build, changing `manylinux1` to `linux` in the `WHEEL` file, re-zipping the archive, and renaming it to again change `manylinux1` to `linux`.

According to [this](https://packaging.python.org/en/latest/specifications/platform-compatibility-tags/) webpage, `manylinux1` should only be used by i386 and amd64 -- it predates python support for any other platform, such as arm64.

Unfortunately I don't know much about python, or "wheels".
