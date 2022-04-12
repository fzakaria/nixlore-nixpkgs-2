From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Tue, 12 Apr 2022 02:06:26 +0000
Message-ID: <161005.c1095827331@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1095827331
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Is systemd already building on mips64/powerpc? If not that could maybe be a reason to have such a flag.

systemd is the default init system on Debian that officially supports both mips64 and powerpc, surely they would have done something to fix that.

There are some pieces of software that we expect to be present and therefore build against. systemd is one of them.

There are 500+ packages that currently depend on systemd without a mechanism to disable the buildInput other than overriding it, so it truly is pointless.
