From: "domust" <domust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Tue, 19 Jan 2021 18:54:41 +0000
Message-ID: <101864.c763051345@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-763051345
X-GitHub-Login: domust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thornycrackers I think I know how to get around problem number 4. https://www.freedesktop.org/software/systemd/man/systemd.exec.html#WorkingDirectory=
I have found this in gitea's derivation: https://github.com/NixOS/nixpkgs/blob/release-19.03/nixos/modules/services/misc/gitea.nix#L407

In short, we need a way to manage mutable application data, which for most Linux applications is stored in `/var/lib`.
I think working directory works for gitea, because they are using relative paths. In our case, paths are absolute, so https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RootDirectory= might make more sense.
