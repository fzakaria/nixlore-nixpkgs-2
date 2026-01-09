From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 09 Jan 2026 14:14:21 +0000
Message-ID: <160923.c3729081037@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3729081037
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Systemd units are designed to be isolated, as evidenced by the fact that they don't inherit `PATH` in the first place. Having the sway module shatter that expectation would be extremely surprising and overall questionable - the flatpak people's apparent ignorance of systemd notwithstanding.

I think you are confusing mechanism and intended effect here. systemd is a way to run code in a controlled environment, yes, puncturing it exactly where you need to.

For the xdg portal, my understanding is that it using PATH is a necessary feature, not a bug. It is *supposed* to be a controlled way to, among other things, run your .desktop files *in your current environment*. In essence, instead of a software being able to say "execute firefox" or "execute xdg-open" (which would inherently, and properly, use PATH—in fact, the whole point of PATH is that the user can change what is executed, isn't it?), it can signal the portal "open the user-approved browser in the user's environment".

You seem to place a lot of meaning to the fact that it's run as a systemd service. But 1) it doesn't need to be; that's just a convenient way to do it; 2) when it is, it still needs to be provided the environment it needs to accomplish its very purpose, executing software in the user's environment (DISPLAY, PATH, ...).

So, yes, you are right: systemd provides isolation for a reason. It's a sensible default. And even here I think it would be bad to blindly pass everything to it.

But, xdg-portal fundamentally **is a tool to execute things in your PATH**, by design. The only big difference is that it can also be used by software that is not allowed to directly execute commands in your PATH.

See, it is completely legitimate for the user to write a .desktop file that says "I want xterm executed", with the desired semantics of executing xterm that is in his PATH. Given that file, it would be broken behavior to 1) execute xterm from somewhere else, or 2) fail to execute xterm.

And the way xdg-portal, by design, accomplishes this is that it searches the user's PATH for the correct binary to execute. The fact that it's a systemd user service is a complete red herring.
