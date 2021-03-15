From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: unset Qt env variables to fix dialog boxes
Date: Mon, 15 Mar 2021 15:42:11 +0000
Message-ID: <116355.r612345158@nixpkgs.nixlore.dev>
In-Reply-To: <116355@nixpkgs.nixlore.dev>
References: <116355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116355#pullrequestreview-612345158
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect the reason to be as follows: While the zoom build recipe is called with `libsForQt5xx.callPackage`, putting `qttools.dev` in zoom's `PATH` is the only connection to nixpkgs' Qt ecosystem. Zoom brings its own Qt libraries. Hence it seems to be a good idea to shield zoom from access to nixpkgs' Qt files to avoid problems from version mismatch or similar troubles. So the commit at hand expands zoom's wrapper script to clear the Qt-related enviornemt variables `QML2_IMPORT_PATH` and `QT_PLUGIN_PATH`.

Makes sense to me. I'd like to add though, that this issue is sourced from the fact that in general, the environment of _any_ Plasma user is impure by default in terms of environment variables, and they leak in this case in a manner that's harmful for this application's functionality.

Speaking of qttools, It's possible it can be removed and we can resolve to using normal `callPackage` - it was added to the `$PATH` of the wrapper in 2018 in https://github.com/NixOS/nixpkgs/pull/43426 .
