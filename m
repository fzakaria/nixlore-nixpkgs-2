From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: build from source
Date: Wed, 19 Apr 2023 06:26:45 +0000
Message-ID: <226974.c1514195604@nixpkgs.nixlore.dev>
In-Reply-To: <226974@nixpkgs.nixlore.dev>
References: <226974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226974#issuecomment-1514195604
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow forgot to VM test my latest iteration :(
So I rolled back to an older version.
Also ran Forgejo in a [nixos-shell](https://github.com/Mic92/nixos-shell) and made sure everything looks and works as expected this time :)

Fix is specific to Forgejo. Gitea could just use the previous version.

A little bit of background:
Forgejo has a custom `build/merge-forgejo-locales.go` script, that modifies and copies the translations from https://codeberg.org/forgejo/forgejo/src/tag/v1.19.1-0/options/locales to https://codeberg.org/forgejo/forgejo/src/tag/v1.19.1-0/options/locale

Technically, the Makefile also has a `go generate` section, but I couldn't really find out if this is actually needed in our case.
That section also has the following comment:

> We generate the backend before the frontend in case we in future we want to generate things in the frontend from generated files in backend

https://codeberg.org/forgejo/forgejo/src/tag/v1.19.1-0/Makefile#L764-L774

This has the potential to make it a cyclic dependency between backend and frontend due to [`static-root-path.patch`](https://github.com/NixOS/nixpkgs/blob/149c5e55062cdb6ca5ef7ad18a660e26db6b36ca/pkgs/applications/version-management/gitea/static-root-path.patch), in a future update :/
But this isn't the case yet. I guess only time will tell? :sweat_smile:
