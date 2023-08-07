From: "queeup" <queeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Mon, 07 Aug 2023 00:53:38 +0000
Message-ID: <244892.c1667033042@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1667033042
X-GitHub-Login: queeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@someplaceguy,
> Actually, it seems to work fine. It relies on not-fully documented behavior, but you can simply add `Storage=none` to `extraConfig` and it will override the `Storage=volatile` that is hardcoded in the NixOS module.

~~Unfortunatly this is not working. Complains about: `/etc/systemd/journald.conf:7: Failed to parse storage setting, ignore; valotile`~~

**Edit**: I was totally missed my wrong spelling. `valotile` != `volatile`. It works like how you describe.

Thank you for reminding me `/etc/systemd/journal.conf.d/*`. I was totally forget that. It works and I will use it.
