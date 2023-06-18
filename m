From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: init at 0.0.6.1+2023-06-18
Date: Sun, 18 Jun 2023 11:50:49 +0000
Message-ID: <237664.c1596115770@nixpkgs.nixlore.dev>
In-Reply-To: <237664@nixpkgs.nixlore.dev>
References: <237664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237664#issuecomment-1596115770
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It works, but it has a bigger deadzone compared to xfce terminal and others and has this delay when switching back to it.
> 
> @lucasew would you mind test with `~/.config/rio/config.toml` adding `performance = "Low"`?

Same issue, but by accident I discovered something.

I installed cmatrix just to test how smooth it is (it is a lot) and this issue basically disappeared. That delay is because the window is waiting a draw call I guess, so I think that a way to trigger a redraw when the window gets focus could solve the problem. I am using xorg tho.
