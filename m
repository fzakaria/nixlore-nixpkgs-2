From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AstrillVPN
Date: Wed, 20 Sep 2023 15:26:55 +0000
Message-ID: <247071.c1727952871@nixpkgs.nixlore.dev>
In-Reply-To: <247071@nixpkgs.nixlore.dev>
References: <247071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247071#issuecomment-1727952871
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran strace on the binary and found the `--noasproxycheck` flag, which allowed me to at least get past that error and log in. I haven't been able to connect yet, I'll update with more info later.

Update 1: It seems like `asproxy` needs to be owned by root and have the setuid bit (`chmod u+s asproxy`), since asproxy is the one calling iptables (at least for OpenWeb). Haven't been able to reach the internet yet, but it connects without errors that I can see.
