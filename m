From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some applications from kde or gnome don't work when installed
Date: Thu, 03 Dec 2020 18:04:30 +0000
Message-ID: <105052.c738183618@nixpkgs.nixlore.dev>
In-Reply-To: <105052@nixpkgs.nixlore.dev>
References: <105052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105052#issuecomment-738183618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more precise, the issue is not that root would be required – in this case e-d-s is D-Bus service that runs on a session bus so it can be completely installed to user profile. The issue is that we would need to make the D-Bus service running on the system aware of the services (e.g. by linking relevant files to `~/.local/share/dbus-1/services/`). Nix packages are self-contained so they cannot really affect environment that way.

See also https://github.com/NixOS/nixpkgs/issues/59833#issuecomment-650786182 for a possible solution but that would no longer be simple.
