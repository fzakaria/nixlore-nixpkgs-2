From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Fri, 22 Sep 2023 09:35:14 +0000
Message-ID: <107233.c1731116610@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1731116610
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know when this changed, but I can now share my screen with zoom on Gnome with Wayland, without doing anything funny to the executable. I think this issue can be closed.

Same here. Running sway.
Still installing zoom with the following expression but I'm not even sure it's still needed.
```
(zoom-us.overrideAttrs (old: {
      postFixup = old.postFixup + ''
        wrapProgram $out/bin/zoom --unset XDG_SESSION_TYPE
        wrapProgram $out/bin/zoom-us --unset XDG_SESSION_TYPE
      '';}))
```
