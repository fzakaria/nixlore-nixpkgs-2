From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver package crashes due to missing GSettings schema path
Date: Tue, 02 Aug 2022 17:14:00 +0000
Message-ID: <184652.c1203004023@nixpkgs.nixlore.dev>
In-Reply-To: <184652@nixpkgs.nixlore.dev>
References: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652#issuecomment-1203004023
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it might actually be a bug in `wrapGAppsHook` – it should already propagate `gtk3`. I would expect `wrapGAppsHook.tests.basic` to include the GTK schemas but it looks like it only does that when `gobject-introspection` is also present like in `wrapGAppsHook.tests.typelib-user`.
