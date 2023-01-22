From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: 3.7.3 -> 3.7.4
Date: Sun, 22 Jan 2023 09:31:02 +0000
Message-ID: <212055.r1264738584@nixpkgs.nixlore.dev>
In-Reply-To: <212055@nixpkgs.nixlore.dev>
References: <212055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212055#pullrequestreview-1264738584
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We may wish to implement this in the module:
```
[Feature 20210815] To make the maillog_file feature more useful,
the postlog(1) command is now set-gid postdrop, so that unprivileged
programs can use it to write logging through the postlogd(8) daemon.
This required hardening the postlog(1) command against privilege
escalation attacks. DO NOT turn on the set-gid bit with older
postlog(1) implementations.
```
Other than that this looks perfect. Tested by nixos tests and sending/receiving mail on my system.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
