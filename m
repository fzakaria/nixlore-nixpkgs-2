From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man: prevent duplication of options
Date: Thu, 31 Mar 2022 21:56:49 +0000
Message-ID: <166509.c1085164805@nixpkgs.nixlore.dev>
In-Reply-To: <166509@nixpkgs.nixlore.dev>
References: <166509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166509#issuecomment-1085164805
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this!

I can confirm this resolves the reported issue.  Although not quite out of the woods yet.

I'm not familiar with docbook really ("what other impact might moving this have?"), so instead of trying to sort that went and diff(oscope)d the manuals (man/html/epub) before and after.

And unfortunately this also changes the HTML and epub manuals.

The HTML one seems visually fine (although options are now blue instead of the red-ish 'code' styling), but comparing with old manual, there are lots of differences like this:
```diff
334c334
<                 <a class="xref" href="options.html#opt-boot.loader.grub.device"><code class="option">boot.loader.grub.device</code></a> to
---
>                 <a class="xref" href="options.html#opt-boot.loader.grub.device"><code class="option"><a class="option" href="options.html#opt-boot.loader.grub.device">boot.loader.grub.device</a></code></a> to
341c341
<                 <a class="xref" href="options.html#opt-boot.loader.systemd-boot.enable"><code class="option">boot.loader.systemd-boot.enable</code></a>
---
>                 <a class="xref" href="options.html#opt-boot.loader.systemd-boot.enable"><code class="option"><a class="option" href="options.html#opt-boot.loader.systemd-boot.enable">boot.loader.systemd-boot.enable</a></code></a>
```
So it seems we're now generating a nested `<a>` for options now (`<a ...>`<a ...>$optionname</a>`</a>`)?

The epub manual diffoscope appears to be the same sort of change, I haven't looked more closely.

For now, just reporting what I found.  No answers/solutions yet :innocent: .
