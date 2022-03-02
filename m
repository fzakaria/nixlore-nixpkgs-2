From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:12:21 +0000
Message-ID: <162460.c1056428132@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460#issuecomment-1056428132
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're copying the file over as a file, `makeDesktopItem` shouldn't be involved at all. If you're including it as Nix code, you can use Nix types.

@K900 I'm not a Nix expert in the slightest. Here's the problem point in that repository:

https://github.com/soywod/himalaya/blob/master/flake.nix#L44-L45
```bash
mkdir -p $out/share/applications/
cp assets/himalaya.desktop $out/share/applications/
```

By adding this additional `value == "true" || value == "false"` line, the build starts working again. I can't tell you any more specifics about the situation (whether or not the file is parsed,or at what point it is parsed) other than the derivation no longer works after the change to `make-desktopitem.nix`.

https://github.com/soywod/himalaya/search?q=makeDesktopItem

Nothing in the repository is using the `makeDesktopItem` function so this behavior is being triggered somewhere.
