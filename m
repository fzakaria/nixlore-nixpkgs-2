From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container start fails if tha container was built with flakes
Date: Mon, 08 Mar 2021 10:28:49 +0000
Message-ID: <115257.c792656090@nixpkgs.nixlore.dev>
In-Reply-To: <115257@nixpkgs.nixlore.dev>
References: <115257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115257#issuecomment-792656090
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was the container a "fresh" one when testing it with flakes? If not, you may want to give it a new name, maybe there's a problem with existing state.

Given that it seems as something's going with your networking during startup, you may want to look at the `journald` logs of the container itself. Those are IIRC in `/var/lib/containers/<container name>/var/log/journal` and can be read with `journalctl --file <filename>`.
