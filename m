From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RustDesk build panics at "could not find system library 'xi'"
Date: Wed, 26 Oct 2022 22:17:37 +0000
Message-ID: <197977.c1292723275@nixpkgs.nixlore.dev>
In-Reply-To: <197977@nixpkgs.nixlore.dev>
References: <197977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197977#issuecomment-1292723275
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the error right now. Can you try this override and see if it fixes the issue:
```nix
(rustdesk.overrideAttrs (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ pkgs.xorg.libXi ];
}))
```

Keep in mind that `rustdesk` does not work in wayland as far as I know: https://github.com/rustdesk/rustdesk#change-wayland-to-x11-xorg
