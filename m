From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05-unstable] tmux + vim paste bug
Date: Wed, 31 Jul 2024 21:31:28 +0000
Message-ID: <215881.c2261497467@nixpkgs.nixlore.dev>
In-Reply-To: <215881@nixpkgs.nixlore.dev>
References: <215881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215881#issuecomment-2261497467
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a problem involving escape delays in tmux+vim recently, try fiddling with the timeout settings of tmux and vim and see if that brings new info.

See https://www.johnhawthorn.com/2012/09/vi-escape-delays/

Overall this smells like a race condition, just brainstorming here but *maybe*:
- it only occurs with tmux+vim because of how their handling chains / interacts (tmux waiting X, then forwarding rapidly etc.)
- UART does not trigger it because it slows the bytes down just enough to not trigger it while the SSH=TCP connection delivers lots of them in a single packet
