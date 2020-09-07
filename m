From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clinfo segfaults with AMD ROCm OpenCL stuff installed
Date: Mon, 07 Sep 2020 06:30:52 +0000
Message-ID: <97311.c688067775@nixpkgs.nixlore.dev>
In-Reply-To: <97311@nixpkgs.nixlore.dev>
References: <97311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97311#issuecomment-688067775
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * channels(root): `"nixos-20.03.2668.7c85b915892, nixpkgs"`

I see that you are running release 20.03. So, I should ask in addition if you are mixing packages from different nixpkgs revisions. Because e.g. using `clinfo` from NixOS 20.03 with ROCm from unstable will not work. The OpenCL ICD mechanism relies on `dlopen()`ing libraries and this does not work well when there is a mixture of e.g. glibc versions.
