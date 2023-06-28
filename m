From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: remove default attachment-cache-dir
Date: Wed, 28 Jun 2023 10:40:01 +0000
Message-ID: <240160.c1611172007@nixpkgs.nixlore.dev>
In-Reply-To: <240160@nixpkgs.nixlore.dev>
References: <240160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240160#issuecomment-1611172007
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The module doesn't generate an error when base-url is not set, so a user making an upgrade without base-url will get a cryptic error.

Yep, and I think also on setting it up for the first time.

> The use case for not setting base-url is to use ntfy only on localhost and not open it to the internet.

Not exactly, by the [docs](https://docs.ntfy.sh/config), `base-url` is needed for attachments URLs or email notifications, otherwise the service could be up without such configuration (exhibit A: my server before GH-234811).

> I'm fine with removing the default personally, but we should have something like [...]

We should, ideally, but this patch is practically damage control.  I have no problem with `attachment-cache-dir` being set and created, as long as it is self-contained and *actually* well tested.
