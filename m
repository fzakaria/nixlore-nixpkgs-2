From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: super-slicer 3D rendering broken in unstable
Date: Tue, 27 Sep 2022 19:06:26 +0000
Message-ID: <193135.c1259932786@nixpkgs.nixlore.dev>
In-Reply-To: <193135@nixpkgs.nixlore.dev>
References: <193135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193135#issuecomment-1259932786
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is just an upstream change: wxWidgets 3.1.5 turned on EGL support by default for wxGLCanvas. Previously it was a build flag but off by default. Source: [wxWidgets 3.1.5 release notes](https://www.wxwidgets.org/news/2021/04/wxwidgets-3.1.5-released/).

Given that Kicad seems to work with 3.1.5+EGL, I'm guessing the slic3r-derivative codebases are doing something wrong when EGL is involved. I guess that sort of makes sense since Kicad needed some ifdefs to make EGL work...
