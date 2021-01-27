From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-guest-agent: fix start service
Date: Wed, 27 Jan 2021 18:28:14 +0000
Message-ID: <110927.c768483877@nixpkgs.nixlore.dev>
In-Reply-To: <110927@nixpkgs.nixlore.dev>
References: <110927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110927#issuecomment-768483877
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This path is assembled in `qga/main.c`, which calls to `qemu_get_local_state_pathname` (from `util/oslib-posix.c`).

This uses the `CONFIG_QEMU_LOCALSTATEDIR` define, which is set in `meson.build`.

For some reason, this is set to `get_option('prefix') / get_option('localstatedir')` (which doesn't work on NixOS). 

I'm not sure how it works on other distros, but we might just want to ship a downstream patch in nixpkgs, that changes this to another path. (and do some digging upstream about why it's done that way).
