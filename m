From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sun, 02 Jan 2022 15:21:45 +0000
Message-ID: <153147.c1003731582@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1003731582
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review! Happy to go with `null` if that's the convention and/or consensus. I'm on the new side to Nix, so perfectly willing to defer to others on this.

One possibility I'd like some feedback on is then changing the default to `null`. This would preserve existing behaviour with regard to `config`, because we write out a file called `Caddyfile` which would then be interpreted as such. This matches the ergonomics of the underlying package better, I think (only explicitly applying a config adapter if you specify an `--adapter` argument, otherwise deciding between `caddyfile` and JSON based on the filename).

cc @jdheyburn
