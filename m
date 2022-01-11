From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: missing Dbus service (regression)
Date: Tue, 11 Jan 2022 18:59:33 +0000
Message-ID: <154613.c1010268097@nixpkgs.nixlore.dev>
In-Reply-To: <154613@nixpkgs.nixlore.dev>
References: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613#issuecomment-1010268097
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, I've also already wondered what broke ...

I think what may have changed is that cdemu has stopped installing a service file. See Section 14 in [its README](https://github.com/cdemu/cdemu/tree/master/cdemu-daemon)

Fortunately, it still provides [examples](https://github.com/cdemu/cdemu/tree/master/cdemu-daemon/service-example), so it shouldn't be too hard to generate a service file on our own.

From a quick glance, I see two ways:
1) rely on the nixos module, to have dbus activate a systemd service, as in the example
2) come up with a dbus - only solution, similar as before
