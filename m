From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cantor: fix linking libR.so and add patch which fixes issue with nix-installed julia
Date: Sat, 14 Oct 2023 22:58:24 +0000
Message-ID: <234479.c1763201944@nixpkgs.nixlore.dev>
In-Reply-To: <234479@nixpkgs.nixlore.dev>
References: <234479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234479#issuecomment-1763201944
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://bugs.kde.org/show_bug.cgi?id=470381#c1, this restriction was introduced to ensure that julia's shared libraries were found at runtime.

Your comment prompted me to look at the bug report again and I saw that it was fixed in https://invent.kde.org/education/cantor/-/commit/5c038e422c8fe2fcc14ddca2f8ec8d8c6fbca592. This patch removes the backend's reliance on the julia executable on the path. I've added the patch from upstream.

I've rebuilt cantor and tested a simple 1+1 in both Julia and R. While testing julia, I used the following configurations

- julia not on path
- julia loading with `nix-shell -p`
- julia installed with `nix profile install`

(It shouldnt really matter since julia is no longer used from the path. But I just wanted to be sure)
