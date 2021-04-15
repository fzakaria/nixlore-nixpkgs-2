From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 15 Apr 2021 06:10:17 +0000
Message-ID: <118192.c820143284@nixpkgs.nixlore.dev>
In-Reply-To: <118192@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#issuecomment-820143284
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I was just reading through https://pypi.org/project/moodle-dl/ and the documentation implies that `moodle-dl` may try to write to the `config.json` file. This would be a problem.
> 
> Can you please comment on this?

`moodle-dl` only writes to the config when the program is run with the `--config`, `--new-token`, `--change-notification-mail` flags or similar. If you don't use these flags (like in this module), the config should not be written to.

At least that's my experience from one semester running with `moodle-dl`.
