From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron,google-chrome: Ozone/Wayland is broken
Date: Sat, 28 May 2022 20:48:52 +0000
Message-ID: <158175.c1140327652@nixpkgs.nixlore.dev>
In-Reply-To: <158175@nixpkgs.nixlore.dev>
References: <158175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158175#issuecomment-1140327652
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of something like `mkElectronDerivation` (for the lack of a better name) that mainly provides the correct runtime dependencies and wrapper options by default (it might also require an attribute like `majorElectronVersion` in case there are breaking changes required to support newer Electron versions but ideally this could be avoided as it's probably annoying for packagers / update scripts). That way all Electron apps should behave the same (apart from the Electron version, etc.) and not miss any optional dependencies (e.g., for Wayland support).

> Do you think we could scrape the custom code out of those packages and pair it to our own build of (the correct version of) electron?

That would be nice and IIRC it's supposed to be possible but I guess it would be the next step after having a basic abstraction. It could provide lots of advantages (security updates, bug fixes, etc.) but of course also drawbacks like incompatibilities.
