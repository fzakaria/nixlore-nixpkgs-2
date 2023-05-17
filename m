From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Wed, 17 May 2023 11:38:59 +0000
Message-ID: <232314.c1551235674@nixpkgs.nixlore.dev>
In-Reply-To: <232314@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#issuecomment-1551235674
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `BUILD_SVE` (and `BUILD_SVE2`) are defined in [cmake/arch.cmake](https://github.com/VectorCamp/vectorscan/blob/vectorscan/5.4.9/cmake/arch.cmake#L40-L62). The `HAVE_SVE`  flag needs to be set.

[CMakeLists.txt](https://github.com/VectorCamp/vectorscan/blob/vectorscan/5.4.9/CMakeLists.txt) tries to be smart and guess a good `GNUCC_ARCH`, this might break because of our wrapped compiler shenanigans.
I think for `HAVE_SVE` detection we have to set the effective march/mtune gcc flags.
