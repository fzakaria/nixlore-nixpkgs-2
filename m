From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build with pynvim-0.4.3
Date: Mon, 03 May 2021 22:45:23 +0000
Message-ID: <121438.c831581455@nixpkgs.nixlore.dev>
In-Reply-To: <121438@nixpkgs.nixlore.dev>
References: <121438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121438#issuecomment-831581455
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until the fix makes it onto the channel you can add an overlay:

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      # https://github.com/NixOS/nixpkgs/pull/121339
      wrapNeovimUnstable = (import (builtins.fetchTarball {
        url =
          "https://github.com/mweinelt/nixpkgs/archive/d603efb0c946d25242954323b9945420f5979f02.tar.gz";
        sha256 = "0zff2pn6xzpnhx6ka51xaxvpkrhdfl9wma2nj0g0flmwpn9s3drg";
      }) { config = { allowUnfree = true; }; }).wrapNeovimUnstable;
    })
  ];
}
```

Replace `wrapNeovimUnstable` with whatever package name you are using for Neovim.
