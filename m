From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad GUI no longer works after ce546c7
Date: Fri, 24 Mar 2023 21:05:06 +0000
Message-ID: <222952.c1483405082@nixpkgs.nixlore.dev>
In-Reply-To: <222952@nixpkgs.nixlore.dev>
References: <222952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222952#issuecomment-1483405082
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason you're installing both the `mullvad` and `mullvad-vpn` packages?

The `mullvad` package only provides the `mullvad` CLI binary, while `mullvad-vpn` provides the `mullvad` CLI binary _and_ the `mullvad-vpn` GUI binary (i.e. `mullvad-vpn` provides both the CLI and GUI tools you'd want to use, so there's no need to install the CLI-only package).

Please remove `mullvad` from your packages list, and everything will work again.

The problem arises because `mullvad-vpn` is packaged based on the `.deb` file Mullvad publishes, while `mullvad` is packaged from their source.
