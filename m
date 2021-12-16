From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Thu, 16 Dec 2021 23:05:34 +0000
Message-ID: <142282.rc770981404@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r770981404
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

```suggestion
- The default authentication mode postgres on unix sockets relies on the client's uid provided by the kernel, rather than a password that you need to be care for. 
```
