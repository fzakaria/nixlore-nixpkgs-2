From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python flask module crashing when passed the --debug flag
Date: Thu, 21 Dec 2023 15:48:33 +0000
Message-ID: <245450.c1866534678@nixpkgs.nixlore.dev>
In-Reply-To: <245450@nixpkgs.nixlore.dev>
References: <245450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245450#issuecomment-1866534678
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's strange, so the general logic is: on reload, the command `[sys.executable, *sys.orig_argv[1:]]` is re-executed. However in your case, despite that the command is pointed to flask unwrapped, the log says the opposite.

Edit: I'm able to reproduce the issue on 23.05! So it is specific to older flask versions.
