From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Fri, 20 Aug 2021 12:03:19 +0000
Message-ID: <100419.c902642999@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-902642999
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did that and I tested with `nixos-shell -I nipkgs=<local-nixpkgs>`. Executing `makemap` does not complain about setgid smtpq anymore. But... an effective call, e.g. `<some input> | makemap hash test.db` keeps complaining with the same `makemap: this program must be setgid smtpq` message. This is strange since `/run/wrappers/bin/makemap` has its gid well set to smtpq -- idem for the corresponding `smtpctl` wrapper.
