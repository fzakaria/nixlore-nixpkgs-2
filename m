From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: root coredumps warn "Cannot resolve systemd-coredump user"
Date: Tue, 27 Apr 2021 10:55:04 +0000
Message-ID: <120803.c827512744@nixpkgs.nixlore.dev>
In-Reply-To: <120803@nixpkgs.nixlore.dev>
References: <120803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120803#issuecomment-827512744
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, `timeout -s ABRT 1s cat` as root does it. amended the original post

addendum: if you want a minimal C example that causes it:
```c
#include <signal.h>
#include <unistd.h>

int main() {
	kill(getpid(), SIGABRT);
}
```
