From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Tue, 22 Nov 2022 20:19:02 +0000
Message-ID: <202180.c1324194146@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1324194146
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just don't think this belongs into the scope of the module.

True. I started writing this before I was aware that there is already a generic solution.

> What could we offer that isn't already solved by services.postgresqlBackup in a much more generic and easily maintainable way?

The only feature I'm missing is automatic removal of older backups. This would actually be really easy because the systemd tmpdirs have an option related to maximum age that seems to cover exactly that, but `services.postgresqlBackup` doesn't seem to use it. So maybe I'd extend `services.postgresqlBackup` by such an option, and then adapt it to `mastodon`?
