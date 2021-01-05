From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Tue, 05 Jan 2021 15:38:01 +0000
Message-ID: <103902.c754712981@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-754712981
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Philipp Kern <notifications@github.com> writes:

> I re-added a script to only call sa-compile if updates have been
> installed.

Should we exit $rc at the end of that script?

> So now we are down to just a superfluous spamd reload in
> that case (because ExecStartPost cannot distinguish the two cases and
> we require elevation to do the systemctl invocation).

Could we use a path unit to do this instead of an ExecStartPost?
(systemd.path(5))
