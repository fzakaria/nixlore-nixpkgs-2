From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Split recursive mkdir with permissions
Date: Sat, 18 Nov 2023 14:23:01 +0000
Message-ID: <236744.c1817522248@nixpkgs.nixlore.dev>
In-Reply-To: <236744@nixpkgs.nixlore.dev>
References: <236744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236744#issuecomment-1817522248
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to improving our shell scripts with ShellCheck!

If `/bin` already exists, then:

* `mkdir -p /bin` will exit successfully, with zero exit code.
* `mkdir /bin` will exit non-zero.

Could this change in behaviour cause problems, e.g. cause `system.activationScripts.binsh` to fail?
