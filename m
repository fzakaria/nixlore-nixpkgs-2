From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Thu, 16 Dec 2021 23:05:39 +0000
Message-ID: <142282.rc770981441@nixpkgs.nixlore.dev>
In-Reply-To: <142282.rc770981404@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.rc770981404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r770981441
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-state-management.section.md b/nixos/doc/manual/development/systemd-state-management.section.md
> @@ -0,0 +1,24 @@
> [...]
> +
> +TODO: section on RuntimeDir, StateDir, WorkingDir
> +
> +### Database connection {#sec-systemd-state-management-database-connection}
> +
> +Most databases have 2 modes of connection, over TCP or over Unix socket. Connecting over a unix socket can provide 2 advantages
> +- 30% performance improvement as packets don't need to be encoder over TCP
> +- The default authentication mode postgres on unix sockets is just with the user name. This will remove the need to manage the password secret

Though it being based on uid, this may be tricky across uid namespaces and therefore containers. I vaguely recall a nixpkgs issue or stackoverflow question about this, but I couldn't find it.
