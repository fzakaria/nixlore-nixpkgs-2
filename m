From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Sun, 23 May 2021 12:29:30 +0000
Message-ID: <123927.c846555522@nixpkgs.nixlore.dev>
In-Reply-To: <123927@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#issuecomment-846555522
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed this so the withIntrospection parameter is removed. However, I'm not sure if it's logical to change it so the withGtkDoc parameter is gone as well.

I also remove the gating on gobject-introspection != null, since I couldn't find any rationale for it and it doesn't seem to be used in nixpkgs itself.

@vcunat I saw that you added that gating here: 7fbcc562609249a6ba81b26064e31c00ed38ebda. Do you have any idea why it was added then? I assume it was to be able to disable it, but since it isn't used within nixpkgs I don't think it's very important. Should be easy to add again if needed.
