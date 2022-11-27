From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Sun, 27 Nov 2022 13:48:00 +0000
Message-ID: <202698.c1328250899@nixpkgs.nixlore.dev>
In-Reply-To: <202698@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#issuecomment-1328250899
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I wonder if we really need/want to do this, or if this should be the responsibility of the NixOS module we will eventually want to add.

Agreed

With the wrapProgram approach, you can't override the viewdir arg anymore at runtime.

If you do want to provide a default you can use substituteInPlace in a hook
```nix
postPatch = ''
  substituteInPlace main.go --replace \
    "var viewDir = \".\"" \
    "var viewDir = \"$out/share/honk\""
'';
```
