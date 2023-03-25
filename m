From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Pantheon: default to mutter 43
Date: Sat, 25 Mar 2023 08:04:09 +0000
Message-ID: <222752.c1483758737@nixpkgs.nixlore.dev>
In-Reply-To: <222752@nixpkgs.nixlore.dev>
References: <222752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222752#issuecomment-1483758737
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick updates:

- Looks like https://github.com/NixOS/nixpkgs/pull/222752#issuecomment-1482202967 is simply "I am (un)lucky" and I can still experience some weird issues with glib 2.76 & mutter 43 (and this is not related to my patch since I tested this with and without the patch)
- The crash mentioned in https://github.com/elementary/gala/issues/1580 can still be reproduced with mutter 43 if I revert https://github.com/NixOS/nixpkgs/commit/a26162335cb4ac4ce8cc7b7bbc44f670da8fb0a8 since those code are [still there in 43 as-is](https://gitlab.gnome.org/GNOME/mutter/-/blob/43.4/clutter/clutter/clutter-actor.c#L11986).
- Multitasking view with multiple display is not working on elementary OS and I also cannot test it, otherwise this branch actually looks okay for me.
- Gala does not support mutter 44 right now, so far I saw https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2718 as an annoying change for us to port things over.

Not motivated to test something right now, I think I will push this to `gnome` soon :upside_down_face: 

![](https://user-images.githubusercontent.com/20080233/227705163-b50a2d61-d509-4bdf-b82c-641cf622fcd2.png)
