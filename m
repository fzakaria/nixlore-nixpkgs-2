From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Fri, 13 Jan 2023 09:23:16 +0000
Message-ID: <210375.c1381527745@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381527745
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not autostart `gpg-agent.service`:

Thank you.  I saw that too.  As far as I know, the service is transitory, and gets restarted when needed.  I experimented with and without agent already running and it made no difference to the result.

> Now I checked it on my virtual machine, it does not work either. Previously worked.

Temperamental perhaps, my search has led me here (it is a 6 year old issue?):
https://dev.gnupg.org/T2818#92294

Some ideas I have are to test with:
- try pinentry-gtk2 instead of text or curses (assuming gpg may have a working text fallback) # https://superuser.com/questions/520980/how-to-force-gpg-to-use-console-mode-pinentry-to-prompt-for-passwords/1327409#1327409
- try somehow remove/block/donot use gpg-agent (assuming it may prompt via stdin in that case, although I remember that was dropped in gpg 2.0) 
- try --pinentry-mode loopback (https://superuser.com/questions/1457167/i-want-to-make-pinentry-use-gui-locally-and-cli-on-ssh/1506076#1506076)
- try ssh localhost -x /and e.g./ export GPG_TTY=$(tty) # (tried this before but belt and braces approach in new builds may discover something)
- raise an issue in https://dev.gnupg.org/ (waiting for my account to be approved)
