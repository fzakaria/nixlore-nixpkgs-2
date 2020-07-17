From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 17 Jul 2020 16:20:57 +0000
Message-ID: <91121.c660201009@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-660201009
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered an issue today in a production environment with NixOS where the certs for my mail server (dovecot and postfix) expired even though they were up to date. Obviously, this was because there was no trigger to reload them. It got me thinking, is a reload service on a per-dependency basis the right solution? For most users, simply specifying a postRun command was sufficient. Maybe we add support for running the postRun scripts as root in a separate service rather than as acme:${group} in the renewal service. Even better, we could add a reloadOnRenew array of services to reload, that way we can append it from various other modules (nginx, httpd, etc) when one becomes dependent on certs.
