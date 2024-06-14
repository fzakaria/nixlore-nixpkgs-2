From: "GabTheBab" <GabTheBab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Fri, 14 Jun 2024 06:25:48 +0000
Message-ID: <158368.c2167306094@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2167306094
X-GitHub-Login: GabTheBab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i bodged together a mostly working build from sources a little while ago but didn't end up finishing it ([link](https://github.com/adrianmgg/windscribe-nix-build-test)) - it can launch the UI and log in but actually connecting to the vpn doesn't work. i'll probably keep working at it and clean the code up to contribute if I can get it working, but there's some patches/notes/etc in there that might be useful to anyone else trying to get this working.

I've run a strace on the helper service and I think I've figured out why your package can't connect, windscribe is trying to access some scripts it expects to be in /etc/windscribe and /opt/windscribe. Of course these things aren't located there on NixOS. Sadly though I don't have the knowledge to fix this. If someone else would like to take a look, just start the helper with strace and try to connect.
