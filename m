From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Fri, 04 Aug 2023 05:53:11 +0000
Message-ID: <245509.c1665050632@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1665050632
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were three build-time package dependencies that quite a number of projects had which needed patching if we are to keep the build-time dependency validation: [cmake](https://github.com/scikit-build/cmake-python-distributions), [ninja](https://github.com/scikit-build/ninja-python-distributions), and [oldest-supported-numpy](https://github.com/scipy/oldest-supported-numpy).

I thought about this a bit and now feel that a good way forward is to stub out these three:

1. https://github.com/NixOS/nixpkgs/pull/246963
2. https://github.com/NixOS/nixpkgs/pull/247064
3. https://github.com/NixOS/nixpkgs/pull/247073

For cmake and ninja, I feel that shadowing the top-level names is reasonable. Right now, many projects that require these tools pick them up from the PyPI packages, and creating these drop-in replacements means they now satisfy dependency validation without any work.

On the other hand, there are not many projects that can depend on the tools directly (meson-python, scikit-build-core, and any projects that use scikit-build-core and have removed their cmake PyPI dependency, of which I could only find one so far in nixpkgs). For these types of projects, even if we forget to depend on the tool directly, depending on the PyPI package should still work.

To everyone: please feel free to share any thoughts or opinions you have too.
