From: "sbuller" <sbuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 14 Apr 2024 15:45:02 +0000
Message-ID: <160923.c2054102609@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-2054102609
X-GitHub-Login: sbuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that whole `let pkgs=...` business, I was trying to deal with infinite recursion myself and it took a bit of doing before I got something working. You should replace `pkgs` and `_prev` with `prev`. To clarify, the underscore on `_prev` is just there to show it's not being used currently and should be removed when you start using `prev` in place of `pkgs`.
