From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Sun, 26 Mar 2023 10:21:13 +0000
Message-ID: <223151.c1484053350@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-1484053350
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansible-core requires the locale have UTF-8 encoding since 2.14.0

Excerpt from the 2.14.0 release notes[^1]
> ansible - At startup the filesystem encoding and locale are checked to verify they are UTF-8. If not, the process exits with an error reporting the errant encoding.

Can you share the output of executing `locale` in a shell, please?
You probably just have to fix your system language to a UTF-8 variant.
Or just run ansible using `LANG=C.UTF-8 ansible`

[^1]: https://github.com/ansible/ansible/blob/7bb078bd740fba8ad43cc69e18fc8aeb4719180a/changelogs/CHANGELOG-v2.14.rst#id11
