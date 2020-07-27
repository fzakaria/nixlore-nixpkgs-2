From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 90: graylog-3.3.2: 1 advisory [8.1]
Date: Mon, 27 Jul 2020 22:37:35 +0000
Message-ID: <94001.c664673516@nixpkgs.nixlore.dev>
In-Reply-To: <94001@nixpkgs.nixlore.dev>
References: <94001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94001#issuecomment-664673516
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case we do, as it is a security-related bugfix. We are aware that it might break setups which were configured incorrectly before this change, but do consider it to be required for secure operations

Well, then I'm in favor of performing a backport. (On master we should probably mention this in the 20.09 release notes).

I'm wondering however how we want to take care of informing users on 20.03:

* We could probably publish a warning in (at least) the 20.03 manual and discourse
* If we can detect such a misconfigurations with some heuristics in the module, we should probably throw a warning.
* We can also unconditionally throw a warning on 20.03 that people should check their graylog.
