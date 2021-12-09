From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Thu, 09 Dec 2021 09:27:08 +0000
Message-ID: <142882.c989666529@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-989666529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlays do not perform recursive merges so when you do `(final: prev: { gnome = { gdm = …; }; })` you replace the whole `gnome` attrset. You would need to use `(final: prev: { gnome = prev.gnome // { gdm = …; }; })`. Though that will not work either because packages in `gnome` will keep referring to the original scope. The proper invocation is `(final: prev: { gnome = prev.gnome.overrideScope' (gfinal: gprev: { gdm = …; }); })`.
