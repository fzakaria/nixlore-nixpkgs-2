From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stage-1: Log to secondary consoles
Date: Fri, 14 May 2021 21:26:45 +0000
Message-ID: <123039.c841512184@nixpkgs.nixlore.dev>
In-Reply-To: <123039@nixpkgs.nixlore.dev>
References: <123039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039#issuecomment-841512184
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be useful to print a message like "This is , input is only accepted on .".

`bootlogd` doesn't know about any input at this time. So it wouldn't really be able to. Adding support for it is probably not that much less work than adding input multiplexing. Additionally, it wouldn't really be able to say it at a useful time. It would likely state it early during boot. So a few dozen stage-1 lines, probably combined with dozens of kernel log, it wouldn't be visible when input is needed.

The stage-1 sh script *could* loop on `console=` parameters to state so. It would know when input is handed-off to the user.
