From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] linux: remove 5.18
Date: Mon, 14 Nov 2022 14:39:41 +0000
Message-ID: <191774.c1313858645@nixpkgs.nixlore.dev>
In-Reply-To: <191774@nixpkgs.nixlore.dev>
References: <191774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191774#issuecomment-1313858645
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO we should not remove kernels on stable branches. It defeats the purpose of a stable branch if packages disappear.

AFAIK kernel 5.18 is not the default for NixOS 22.05, 5.15 is, right?

I would argue that it's kind of the user's fault if he has manually overridden the default configuration to select a kernel which was not going to be supported over the lifetime of the distribution he is running. Since he has already manually overridden the kernel once, I don't think it's unreasonable to force the user to manually select a new kernel when the version he's running reaches end-of-life.

I would agree with you more if we were talking about some kind of software without any security implications, but we're talking about letting a user keep running a kernel with known vulnerabilities (such as CVE-2022-3628) in a stable, supported release, without him being aware of it, which, if exploited, could potentially negatively and substantially affect the user and his data, the networks he is connected to, and even the Internet as a whole.

I wouldn't be against keeping kernel 5.18 in NixOS 22.05 as long as we make sure that, to let the user keep running it, he'd somehow have to manually override some kind of safeguard (such as a config error/exception, not just a warning which would easily be missed) in the NixOS config.
