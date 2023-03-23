From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.mutter42:_42.7_=E2=86=92_42.9?=
Date: Thu, 23 Mar 2023 00:44:04 +0000
Message-ID: <222374.c1480430422@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374#issuecomment-1480430422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does not sound like it should fix anything. `g_list_copy` just makes a shallow copy of the (linked) list so if it crashes in https://gitlab.gnome.org/GNOME/mutter/-/blob/42.9/clutter/clutter/clutter-actor.c#L12318, it should crash when copying the list. The dereferencing would need to occur for shallow copy as well.

**Edit:** yeah, it does https://gitlab.gnome.org/GNOME/glib/-/blob/bd63436fadf5f36001fa5223d3f4e6dc0a7d56cc/glib/glist.c#L766
