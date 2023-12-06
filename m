From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx fails during "nixos-rebuild switch"
Date: Wed, 06 Dec 2023 02:27:09 +0000
Message-ID: <150050.c1841983202@nixpkgs.nixlore.dev>
In-Reply-To: <150050@nixpkgs.nixlore.dev>
References: <150050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150050#issuecomment-1841983202
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this too every now and then. Could this be related to `RestrictNamespaces` or `PrivateTmp`, both of which are currently enabled by `systemd.services.nginx`?

Some more data points: Running `systemd reload nginx.service` directly results on the same error (as expected). After restarting `nginx.service` (and `nginx-reload-config.service`) both services get out of the failed state.
