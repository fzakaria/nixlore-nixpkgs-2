From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit marked as insecure causes nixos-unstable to fail evaluation for dbus
Date: Wed, 30 Nov 2022 21:53:14 +0000
Message-ID: <203111.c1332779440@nixpkgs.nixlore.dev>
In-Reply-To: <203111@nixpkgs.nixlore.dev>
References: <203111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203111#issuecomment-1332779440
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed my case by checking for references to the package using `rg -l qtwebkit-5.212.0-alpha4 /nix/store` and then [uninstalling the only package which used it](https://gitlab.com/engmark/root/-/merge_requests/286/diffs).
