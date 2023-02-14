From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.70 -> 0.9.72
Date: Tue, 14 Feb 2023 15:07:51 +0000
Message-ID: <211245.c1429897356@nixpkgs.nixlore.dev>
In-Reply-To: <211245@nixpkgs.nixlore.dev>
References: <211245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211245#issuecomment-1429897356
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting this specific commit https://github.com/netblue30/firejail/commit/7ad735deafa80114a17b20790de63f7e973b1bb4 fixes the issue for me

Changing line https://github.com/netblue30/firejail/blob/7ad735deafa80114a17b20790de63f7e973b1bb4/src/firejail/sandbox.c#L531
```
	else if (!arg_appimage && !arg_doubledash) {
```
to
```
	else if (!arg_appimage) {
```
fixes it :)
