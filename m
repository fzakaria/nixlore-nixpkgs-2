From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Fri, 06 Jan 2023 19:54:58 +0000
Message-ID: <208299.c1374059818@nixpkgs.nixlore.dev>
In-Reply-To: <208299@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#issuecomment-1374059818
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only the nested configuration line `tpl.mindthedark.autoDark` fails. Not sure how to configure parameters like this with the new `settings` option.

Thanks for pointing that out, that was a small oversight. Is fixed now and the tests now also validate the nested config-generation.

> Will the `extraConfig` option be dropped in the future or is it still required?

Looking at my deployment(s) I would not miss it. In theory one could have settings which e.h. change in regard to the users IP address. But with the config caching employed by Dokuwiki... Not sure how good this would actually work :thinking:
Unless anyone can come p (the more cursed the more interested I am in it) use case which is not covered with the `._raw` helper (e.g. different templates based on Users IP-Address, however this would probably be broken by the config caching?) I'd be fine / in favor of also drop-deprecating this.
