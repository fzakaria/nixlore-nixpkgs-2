From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Thu, 17 Aug 2023 13:22:21 +0000
Message-ID: <247766.c1682279291@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1682279291
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-contacts will need Vala 0.56.11 (that contains [this commit](https://gitlab.gnome.org/GNOME/vala/-/commit/bac7c570dccb056e917aef93b4343382be2aef34)) to build, I think I might squash & rebase this branch and add new mass-rebuilds **no earlier than** next week.

```
../src/contacts-store.vala:176.5-176.34: error: The name `section_sorter' does not exist in the context of `Gtk.SortListModel' (gtk4)
  176 |     this.sort_model.section_sorter = new IndividualSectionSorter ();
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                  
../src/contacts-store.vala:52.3-52.38: note: `sort_model' was declared here
   52 |   private Gtk.SortListModel sort_model;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ 
Compilation failed: 1 error(s), 0 warning(s)
```

Edit: We should have latest Vala now.
