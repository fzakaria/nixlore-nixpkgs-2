From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.meson-python: 0.12.1 -> 0.13.2, python311Packages.python-rtmidi: 1.4.9 -> 1.5.4, ledfx: 2.0.67 -> 2.0.69
Date: Wed, 05 Jul 2023 12:38:04 +0000
Message-ID: <240791.c1621673953@nixpkgs.nixlore.dev>
In-Reply-To: <240791@nixpkgs.nixlore.dev>
References: <240791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240791#issuecomment-1621673953
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first group of failures is because they expect a specific darwin sdk framework to be present
> 
> ```
> >       assert name.group('plat') == PLATFORM
> E       AssertionError: assert 'macosx_10_12_x86_64' == 'macosx_10_16_x86_64'
> E         - macosx_10_16_x86_64
> E         ?            ^
> E         + macosx_10_12_x86_64
> E         ?            ^
> tests/test_wheel.py:182: AssertionError
> ```
> 
> We can substitute them with our version.

~~10.16 is a compatibility version for macOS 11.0. Is it actually using 11.0 APIs or just hard-coding a particular SDK assumption?~~

Never mind, this is a purity issue. It’s picking up the version of the builder (e.g., on my macOS 13.4.1 system).

```
E       AssertionError: assert 'macosx_11_0_arm64' == 'macosx_13_0_arm64'
E         - macosx_13_0_arm64
E         ?         ^
E         + macosx_11_0_arm64
E         ?         ^
```
