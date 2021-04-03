From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: fix build on non-Linux
Date: Sat, 03 Apr 2021 13:44:47 +0000
Message-ID: <118276.rc606666546@nixpkgs.nixlore.dev>
In-Reply-To: <118276.rc605974414@nixpkgs.nixlore.dev>
References: <118276@nixpkgs.nixlore.dev> <118276.rc605974414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118276#discussion_r606666546
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -10,7 +10,8 @@
>  , libxml2
>  , wayland
>  , expat ? null # Build wayland-scanner (currently cannot be disabled as of 1.7.0)

I've removed the `null` part in ea099211e0c4dc8163ad6cbda3abddd3e75bf5b4 and submitted https://gitlab.freedesktop.org/wayland/wayland/-/merge_requests/128 to make it "optional" (but this currently doesn't help us as we'd need a separate `wayland-scanner` package).
