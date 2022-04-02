From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man: prevent duplication of options
Date: Sat, 02 Apr 2022 15:42:09 +0000
Message-ID: <166509.c1086664647@nixpkgs.nixlore.dev>
In-Reply-To: <166509@nixpkgs.nixlore.dev>
References: <166509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166509#issuecomment-1086664647
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, building the manual with `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and looking at `result/share/doc/nixos/options.html`, I see only single link:

Wow I wasn't sure how this was possible (some impurity from somewhere?) until realized: I was comparing the `index.html`'s while you compared the `options.html`.  Only you mentioned which you compared and I didn't :innocent: .

With this detail realized, I agree `options.html` only has the one link.  `index.html` has the change I mentioned, however.
And comparing against the manual before this, `options.html` has a change as well:

Before:
```
<code class="option">appstream.enable</code>
```
After:
```
<a class="option" href="options.html#opt-appstream.enable">appstream.enable</a>
```
Which changes the manual visually and makes each option a link to itself (same page, but with anchor for that option).  This actually seems like reasonable or even desirable behavior for me-- it helps easily create links to options if you're browsing and want to share.

Anyway, mostly want to make sure we like the new output! :+1:
