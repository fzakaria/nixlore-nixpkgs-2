From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Tue, 22 Aug 2023 13:06:28 +0000
Message-ID: <242359.c1688152680@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1688152680
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't checked the changes here against my own derivations, but I can already leave some notes:
- `oneVPL`/`oneVPL-intel-gpu` would probably be better names for those packages as they more closely resemble the upstream name.
- You need to tell `oneVPL` where to find the shared libraries for `intel-media-sdk` or `oneVPL-intel-gpu`. This can by done by specifying the `ONEVPL_SEARCH_PATH` environment variable at **runtime**.

If you want to try whether `oneVPL` actually works you should add something like this to your NixOS configuration:
```nix
environment.variables.ONEVPL_SEARCH_PATH = lib.strings.makeLibraryPath (with pkgs; [intel-media-sdk oneVPL-intel-gpu]);
```
