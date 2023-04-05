From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Wed, 05 Apr 2023 10:49:26 +0000
Message-ID: <223664.c1497287344@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1497287344
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess my only remaining question (https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157942052) is why don't we remove backendStdenv entirely now? seems like it's a footgun that is no longer needed after this pr?

Oh, we still are using it, in downstream packages 🙃 E.g. in tensorflow we're currently swapping the stdenv for backendStdenv, so that tf does use gcc11.

With this PR though, tensorflow will not only consume gcc11, it'll consume gcc11 with gcc12's libstdc++.
Further, after this PR, cudaPackages themselves should stop propagating gcc11's libstdc++

The footgun is at `backendStdenv.cc.cc` (the unwrapped compiler), but `backendStdenv.cc` and `backendStdenv.mkDerivation` are all fine
