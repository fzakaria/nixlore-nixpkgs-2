From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: fix Darwin build by disabling GCD
Date: Thu, 06 Aug 2020 09:49:57 +0000
Message-ID: <94750.c669830892@nixpkgs.nixlore.dev>
In-Reply-To: <94750@nixpkgs.nixlore.dev>
References: <94750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94750#issuecomment-669830892
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jonringer ! Turns out pthreadpool attempts to use GCD anyway in a header, even if it's configured not to in CMake. So, I have updated the patch to fix this.

I also found that `install_name_tool` was still called on the `dev` output rather than `lib`. I have fixed that as well.

Hopefully it will build now. It would be nice if someone with Darwin privileges could trigger the build again.
