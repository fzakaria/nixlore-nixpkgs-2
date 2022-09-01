From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Thu, 01 Sep 2022 18:36:59 +0000
Message-ID: <189217.c1234644415@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1234644415
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but there will be times where software has optional nvidia capabilities, and we don't really want to add cuda to the build graph as it makes it: 1) unfree 2) bigger closure 3) only useful to nvidia users.

Mmm, I see. What is your take on the current pattern of adding a build argument like `enableCuda` which defaults to false but allows users to override? For ML packages, we have a pattern of keeping both eg `jaxlib` and `jaxlibWithCuda` so that end users can choose between the smaller, non-CUDA version and the larger, unfree, CUDA-enabled version.

Would that kind of pattern solve this problem?
