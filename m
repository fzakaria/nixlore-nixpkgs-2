From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: non-destructively check for open ports
Date: Fri, 27 Oct 2023 05:53:54 +0000
Message-ID: <157195.c1782338466@nixpkgs.nixlore.dev>
In-Reply-To: <157195@nixpkgs.nixlore.dev>
References: <157195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157195#issuecomment-1782338466
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was necessary to work around this with an [ugly hack](https://gitlab.com/engmark/root/-/blob/cc4bfd44d45afcc65d079995a88748aeb233a769/tests/ssh.nix#L59-59) in case of a service which would shut down as soon as anything connected to it.

Fixing this would also fix the issue of `nc -z` having no timeout, and `wait_for_open_port` hanging ~50-80% of the time on a GitLab test runner while passing every time locally.

~By the way, is there any reason not to use [Python code](https://stackoverflow.com/a/35370008/96588) to check this?~
