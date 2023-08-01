From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.12 -> 1.1.0-beta.13
Date: Tue, 01 Aug 2023 13:00:06 +0000
Message-ID: <246564.c1660263894@nixpkgs.nixlore.dev>
In-Reply-To: <246564@nixpkgs.nixlore.dev>
References: <246564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246564#issuecomment-1660263894
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, I was also working on that.  We'll also need module updates, since kanidmd now creates a unix socket. This is what `admin_bind_path` points at.

https://github.com/NixOS/nixpkgs/commit/2b5e84897e1e78599af51664eadf52253f7ce53d

> default_unix_shell_path

This was provided as a fix for us, since we don't have `/bin/bash` and users on the kanidm Matrix were running into issues with a missing default shell for kanidm pam users. https://github.com/kanidm/kanidm/issues/1919

> default_config_path

I expected this to point to the `server.toml`, so I symlinked that into `/etc/kanidm/server.toml`.
