From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in the elementary greeter does not work
Date: Sun, 11 Oct 2020 03:30:34 +0000
Message-ID: <100119.c706644150@nixpkgs.nixlore.dev>
In-Reply-To: <100119@nixpkgs.nixlore.dev>
References: <100119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100119#issuecomment-706644150
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the link. I went through that discussion, and it looks like the problem in that case was that the they had zsh configured as the user’s shell, but it was not added to `/etc/shells` – this probably worked fine most of the time but Polkit would not allows anything to be done with the `SHELL` variable set to zsh, and it was set because the call was happening in the user’s session with the environment configured.

I’m not sure I understand how this can be related here, because I am talking about the greeter, where there is no user session yet. (My user has zsh configured as the shell indeed, but it is present in `/etc/shells`.)
