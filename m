From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.llfuse fails to build on Darwin
Date: Fri, 26 Mar 2021 13:14:40 +0000
Message-ID: <117665.c808205653@nixpkgs.nixlore.dev>
In-Reply-To: <117665@nixpkgs.nixlore.dev>
References: <117665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117665#issuecomment-808205653
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I needed to disable the test for llfuse. FUSE packages would need macFUSE to be installed at runtime, but we probably shouldn't require it at build time as it's an external dependency. I didn't notice this because I had macFUSE installed on the machine I tested the previous PR with.
