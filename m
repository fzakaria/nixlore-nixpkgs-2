From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tshark: alias to wireshark-cli
Date: Tue, 31 May 2022 02:42:50 +0000
Message-ID: <162940.c1141610929@nixpkgs.nixlore.dev>
In-Reply-To: <162940@nixpkgs.nixlore.dev>
References: <162940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162940#issuecomment-1141610929
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC the situation is now (master, nixos-22.05) that there are conflicting definitions of `tshark`:

```
❯ ag 'tshark = ' pkgs/top-level/all-packages.nix pkgs/top-level/aliases.nix
pkgs/top-level/all-packages.nix
26493:  tshark = wireshark-cli;

pkgs/top-level/aliases.nix
1359:  tshark = throw "'tshark' has been renamed to/replaced by 'wireshark-cli'"; # Converted to throw 2022-02-22
```

And trying to use `tshark` results in:

```
❯ nix-instantiate  -A tshark
error: Alias tshark is still in all-packages.nix
```
