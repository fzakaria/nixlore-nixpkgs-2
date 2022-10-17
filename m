From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Mon, 17 Oct 2022 19:53:36 +0000
Message-ID: <195744.c1281398946@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1281398946
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I `diff`ed the output before and after this change. Besides the bunch of unreproducible .pyc, here's what I noticed:

1. The {dist,egg}-info of qutebrowser changed somewhat: the GPL license disappeared, a SOURCES.txt and requires.txt files appeared
2. The qutebrowser wrapped now has compatibility with [easy_install](https://xkcd.com/1987/) (yay, I guess)
3. A bunch of files in /share/qutebrowser/scripts disappeared:
    - link_pyqt.py
    - setupcommon.py
    - testbrowser_webengine.py
    - testbrowser_webkit.py
  This looks like testing stuff and doesn't seem to have ever been working.

So, I don't see any practical downside.
