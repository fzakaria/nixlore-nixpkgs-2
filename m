From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove StandardOutput=syslog, StandardError=syslog lines
Date: Thu, 13 Aug 2020 19:43:59 +0000
Message-ID: <95353.r467077263@nixpkgs.nixlore.dev>
In-Reply-To: <95353@nixpkgs.nixlore.dev>
References: <95353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95353#pullrequestreview-467077263
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not familiar with syslog and I was a bit worried this could break some syslog-based setups. I just had a quick look at how syslog is supposed to collect a systemd service output.

According to the [journald.conf](https://www.man7.org/linux/man-pages/man5/journald.conf.5.html) manpage, it looks like the current way to go is to enable the `ForwardToSyslog` option. This will make journald spinup a syslog socket to `/run/systemd/journald/syslog`. As a footnote: our [rsyslog](https://github.com/NixOS/nixpkgs/blob/14d83b60dfb04faba579a852a3fa01dbc790750a/nixos/modules/services/logging/rsyslogd.nix#L11) module will ingest this socket by default.

Overall, you want your syslog data to be first ingested by the journal. Removing these entries makes sense and is unlikely to break any existing setup.

LGTM

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
