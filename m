From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Tue, 04 Aug 2020 15:07:07 +0000
Message-ID: <92775.c668652591@nixpkgs.nixlore.dev>
In-Reply-To: <92775@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#issuecomment-668652591
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To recapitulate, `evolution-data-server` looks for plug-ins in path that is hardcoded in its code so we either need to change the strings to a predefined value like `/run/current-system/sw/lib/evolution-data-server` or change it to a new store path where we install the plug-ins.

The former has an advantage that it can be done in advance during the initial build and there is no need to rebuild programs that depend on e-d-s (e.g. geary or gnome-shell) but it also requires a global location to install plug-ins.

The latter will allow us to have self-contained `evolution-with-plugins` but we will need to rebuild/replace all things that depend on `evolution-data-server` with a new derivation that combines `e-d-s` tree and plug-in trees and replaces all references to the original trees with the new `$out`. (We cannot just place it in different derivation since that would introduce a dependency cycle.)

And we cannot forget that `evolution-ews` installs to extension points for `evolution` in addition to `e-d-s`, so we would need to repeat these steps there too.

So I think the easiest way forward would be patching `e-d-s` and `evolution` to use `/run/current-system/sw` or some environment variable in addition to original paths as suggested in the [ML](https://mail.gnome.org/archives/evolution-list/2016-May/msg00241.html) but it will be tedious with so many supported extension points.
