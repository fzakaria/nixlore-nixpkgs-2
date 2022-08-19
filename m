From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon crashes and breaks when launching "Virtual keyboard"
Date: Fri, 19 Aug 2022 09:51:06 +0000
Message-ID: <101881.c1220480478@nixpkgs.nixlore.dev>
In-Reply-To: <101881@nixpkgs.nixlore.dev>
References: <101881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101881#issuecomment-1220480478
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm installing caribou fixes the issue. I haven't really looked into it yet, the related line is likely at
https://github.com/linuxmint/cinnamon/blob/5.4.10/js/ui/virtualKeyboard.js#L268

And I managed to SIGSEGV gjs-console (cjs-console) in a `nix-shell -p cinnamon.cjs -p gnome.caribou` shell with:

```js
const Caribou = imports.gi.Caribou;
new Caribou.KeyboardModel({ keyboard_type: 'tablet' });
```
I search for the output `Failed to load keyboard file tablet/us: Could not find layout file for us`, and found this https://github.com/GNOME/caribou/blob/master/libcaribou/xml-deserializer.vala#L33

So I do `XDG_DATA_DIRS=$(nix-build -A gnome.caribou)/share:$XDG_DATA_DIRS` and the SIGSEGV is gone. So I guess caribou is needed for this case.
