From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: enable extra features
Date: Sun, 22 Jan 2023 20:46:02 +0000
Message-ID: <212134.c1399603194@nixpkgs.nixlore.dev>
In-Reply-To: <212134@nixpkgs.nixlore.dev>
References: <212134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212134#issuecomment-1399603194
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is due to libnl/delay accounting support not being enabled.
> 
> That is wrong. By default the global option `Show tabs for screens` is turned off which means the tab is not displayed but you can still hid Tab and I am using the IO Tab right now already.

The problem is not the tabs not showing up, but all the missing information, including, importantly, the command column (it's possible that this is an htop bug, columns that are on by default but not actually supported by the current build might cause it to give up and not render the other ones). See screenshots for comparison.

Also, the option you mentioned is actually on by default, but only for "new installs" (ie, when the config file didn't previously exist). See https://github.com/htop-dev/htop/issues/1057.
