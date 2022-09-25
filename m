From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Pantheon: libsoup_3 build fixes
Date: Sun, 25 Sep 2022 06:31:16 +0000
Message-ID: <192174.c1257131805@nixpkgs.nixlore.dev>
In-Reply-To: <192174@nixpkgs.nixlore.dev>
References: <192174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192174#issuecomment-1257131805
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the terminal freezes when closing because `Posix.kill (this.child_pid, 0)` never returns non 0 value, still looking into it: https://github.com/elementary/terminal/blob/6.1.0/src/Widgets/TerminalWidget.vala#L311
