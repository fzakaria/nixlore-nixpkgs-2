From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Tue, 29 Jun 2021 09:00:44 +0000
Message-ID: <126285.c870413984@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-870413984
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`illegal hardware instruction` is interesting. That should normally only happen if your CPU doesn't support some instruction set extension that `tg_owt`(?) requires by default. Could you also paste the output of `/proc/cpuinfo`?

If this instruction comes from https://github.com/desktop-app/tg_owt (a stack trace might be helpful to track down the source) then we could patch the source to avoid the extension set (a quick grep though the source-code reveals a lot of such conditionals).

Edit: Forgot to mention: The instruction could obviously also come from libtgviop or Telegram-Desktop (bundles a lot of 3rd party libraries). A stack trace might be required to track it down (vs. looking though all sources).
