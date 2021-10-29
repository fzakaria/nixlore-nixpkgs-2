From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Fri, 29 Oct 2021 22:50:27 +0000
Message-ID: <143272.c955088983@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-955088983
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By comparing `/proc/<pid>/environ` between `kwin_wayland{,_wrapper}`, exactly `TZDIR` is dropped when the wrapper running `kwin_wayland`, no other environment variable are added, removed or modified.

`kwin_wayland` is wrapped to gain CAP_SYS_NICE,
https://github.com/NixOS/nixpkgs/blob/b0d580340086409e6181643a37d82d834a164bf2/nixos/modules/services/x11/desktop-managers/plasma5.nix#L219-L225

I'm not sure how the `security.wrappers` work, but simply removing this wrapper just fix the clock widget issue. But it's definitely not a good idea since `kwin_wayland` is expecting to be real time scheduled.

cc @rnhmjoj
