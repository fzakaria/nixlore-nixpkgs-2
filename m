From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get Harfbuzz-0.0.gir into gobject-introspection?
Date: Sun, 20 Sep 2020 18:59:58 +0000
Message-ID: <98341.c695822945@nixpkgs.nixlore.dev>
In-Reply-To: <98341@nixpkgs.nixlore.dev>
References: <98341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98341#issuecomment-695822945
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the gir in
```
harfbuzz.dev
└── share
    └── gir-1.0
        └── HarfBuzz-0.0.gir
```

please see https://nixos.org/manual/nixpkgs/stable/#sec-language-gnome.
The bit on `gobject-introspection` setup hook and `wrapGAppsHook` are likely the issue here, and that I'm guessing `wrapGAppsHook` is missing from `nativeBuildInputs`.
