From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Wed, 26 Oct 2022 10:09:12 +0000
Message-ID: <196817.c1291803184@nixpkgs.nixlore.dev>
In-Reply-To: <196817@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#issuecomment-1291803184
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When enabling Steam Runtime and launching anything

Fixed. I don't like very much how I did it though, I would have preferred doing this:
```nix
  postPatch = ''
    substituteInPlace bottles/backend/wine/winecommand.py \
      --replace \
        'command = f"{runner} {command}"' \
        'command = f"{'' if runner == 'wine' or runner == 'wine64' else '${steam-run}/bin/steam-run '}{runner} {command}"' \
      --replace \
        'command = f"{_picked['entry_point']} {command}"' \
        'command = f"${steam-run}/bin/steam-run {_picked['entry_point']} {command}"'
  '';
```

But strings interrupt each other if I do this.

EDIT: Solved it.
