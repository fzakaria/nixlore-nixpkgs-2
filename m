From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Sun, 29 May 2022 16:51:54 +0000
Message-ID: <170781.c1140485935@nixpkgs.nixlore.dev>
In-Reply-To: <170781@nixpkgs.nixlore.dev>
References: <170781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781#issuecomment-1140485935
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
when I pulled the PR and did a rebase I only get an error concerning the timezones (see also https://github.com/paperless-ngx/paperless-ngx/pull/579). The point is that paperless-ngx requires django_4. 
When switching to django_4 we get a problem with django-extensions, since it isn't really compatible with django4.

They released django 4 support two days ago (see [here](https://github.com/django-extensions/django-extensions/pull/1698)) but there is no release, yet.

For things to move forward, we need to update django-extensions to include this fix and then (to address the failures with the barcode reader) we'll probably need to add `zbar` (I would need to see the full error, though). But this was a common issue in paperless-ngx with the barcode reader feature.

I work on paperless-ngx and use a nix setup to work on it. If you want you can have a look at it [here](https://github.com/gador/paperless-ngx/blob/98f28d2b4b6e485d2ff881469cd956f1fbb0cdc8/nix-env/python.nix)

The branch `add-nix` contains everything needed. It is intended to run `nix-shell nix-env`.
