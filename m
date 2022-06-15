From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Wed, 15 Jun 2022 16:32:34 +0000
Message-ID: <172225.c1156688392@nixpkgs.nixlore.dev>
In-Reply-To: <172225@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#issuecomment-1156688392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we look at the last lines of the build failure:
```
checking whether getc_unlocked is declared... yes
checking build system type... build-aux/config.guess: unable to guess system type
This script, last modified 2006-06-06, has failed to recognize
the operating system you are using. It is advised that you
download the most up to date version of the config scripts from
  http://savannah.gnu.org/cgi-bin/viewcvs/*checkout*/config/config/config.guess
and
  http://savannah.gnu.org/cgi-bin/viewcvs/*checkout*/config/config/config.sub
If the version you run (build-aux/config.guess) is already up to date, please
send the following data and any information you think might be
pertinent to <config-patches@gnu.org> in order to provide the needed
information to handle your system.
config.guess timestamp = 2006-06-06
uname -m = aarch64
uname -r = 5.15.43
uname -s = Linux
uname -v = #1-NixOS SMP Wed May 25 12:42:07 UTC 2022
/usr/bin/uname -p = 
/bin/uname -X     = 
hostinfo               = 
/bin/universe          = 
/usr/bin/arch -k       = 
/bin/arch              = 
/usr/bin/oslevel       = 
/usr/convex/getsysinfo = 
UNAME_MACHINE = aarch64
UNAME_RELEASE = 5.15.43
UNAME_SYSTEM  = Linux
UNAME_VERSION = #1-NixOS SMP Wed May 25 12:42:07 UTC 2022
configure: error: cannot guess build type; you must specify one
```> It is advised that you download the most up to date version of the config scripts from

We are not doing this but we can get a newer version by running autoreconfHook which we should try before introducing any conditionals.
