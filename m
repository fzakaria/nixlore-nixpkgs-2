From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Mon, 22 May 2023 16:31:56 +0000
Message-ID: <232314.c1557542641@nixpkgs.nixlore.dev>
In-Reply-To: <232314@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#issuecomment-1557542641
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the [logs](https://logs.ofborg.org/?attempt_id=6f3aebce-da7b-4f31-b526-899927644f1a&key=nixos%2Fnixpkgs.232314), the issue originates from [build_wrapper.sh](https://github.com/VectorCamp/vectorscan/blob/b4bba94b1a250603b0b198e0394946e32f6c3f30/cmake/build_wrapper.sh), which contains a bunch of GNU toolchain dependent stuff, and dependencies on other GNU tools. 
I think fat runtime defaults to enabled, as this script is used only on [that codepath](https://github.com/VectorCamp/vectorscan/blob/b4bba94b1a250603b0b198e0394946e32f6c3f30/CMakeLists.txt#L1277).
This causes the build errors IMHO. 

I explicitly disable it on darwin, when build statically: https://github.com/vlaci/pyperscan/blob/e8073597ef9532878d9209acf68c97f5a7433985/hyperscan-sys/build.rs#L84
