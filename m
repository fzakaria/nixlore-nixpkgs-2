From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Thu, 12 Jan 2023 21:23:09 +0000
Message-ID: <210375.c1381008493@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381008493
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin

> Try removing `pinentry-curses` from `environment.systemPackages`

Thank you, I did that - as it is only a headless mail server there were no environment.systemPackages in this build.  All the messages appear to be ok, I see:
```txt
gpg: DBG: chan_4 -> OPTION putenv=XDG_SESSION_TYPE=tty
gpg: DBG: chan_4 <- OK
```
I've been digging around and seen many pinentry issues but no obvious way to get into the route cause.

It appears to be pinentry giving ERR 67108949 immediately that is not waiting for input:
```txt
gpg: DBG: chan_4 -> END
gpg: DBG: chan_4 <- ERR 67108949 No pinentry <GPG Agent>
```
