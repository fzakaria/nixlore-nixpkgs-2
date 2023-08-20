From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cava: add pipewire support
Date: Sun, 20 Aug 2023 22:07:43 +0000
Message-ID: <250025.r1585967312@nixpkgs.nixlore.dev>
In-Reply-To: <250025@nixpkgs.nixlore.dev>
References: <250025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250025#pullrequestreview-1585967312
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! But you might want to make pipewire support optional with something like

```nix
{
 # ...
  , withPipewire ? true
}: 
```

and 
```nix
buildInputs = [ ] ++ lib.optionals withPipewire [ pipewire ];
```

Not everyone uses PW.
