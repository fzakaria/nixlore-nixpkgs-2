From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 16:08:01 +0000
Message-ID: <222536.c1586233144@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1586233144
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is that maintaining exceptions is very impractical for maintenance, not that it isn't possible in theory. Someone has to do it on every release, and I'm not very keen on being that person. The way the module is structured now allows updates without changes to the module. That being said, your `pkgs.formats.keyValue` suggestion would be a valid way to replace `extraConfig` with something more usable, without going full RFC42.

> Why? I'm not familiar with hostapd's options but from what I can figure the only thing whose position actually matters is the position of the bss setting in relation to the other settings (the other sorting I do is pretty much just so the final config file is more organized).

`sae_passwords` is one example where order matters (due to last-match logic), and it was introduced not too long ago. So assuming this might happen again is not so far-fetched.

> You don't have to explicitly list every possible parameter, it can just be general enough so that every option can be specified, and doesn't have to forbid invalid settings (not to mention that extraConfig has the exact same problems, but on top of that doesn't allow you to use any of the nice NixOS option stuff like mkDefault).

For proper RFC42 you really would have to do that. hostapd has too many options that take specially formatted lists (some with duplicate key mechanics, some without) and we'd ideally want to disallow using global options in bss-config segments and vice-versa.

Just replacing `extraConfig` by `pkgs.formats.keyValue` with `listsAsDuplicateKeys = true` is definitely an option that I would consider. It would solve your `mkDefault` problem, but doesn't introduce additional maintenance cost. Let's wait one or two days for other people to voice their opinions.
