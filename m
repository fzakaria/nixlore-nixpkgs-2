From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Thu, 17 Feb 2022 03:35:19 +0000
Message-ID: <160417.rc808647981@nixpkgs.nixlore.dev>
In-Reply-To: <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r808647981
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,35 @@
> [...]
> - This derivation is impure: it relies on an Xcode toolchain being installed
> - and available in the expected place. The values of sandboxProfile
> - are copied pretty directly from the MacVim derivation, which
> - is also impure. In order to build you at least need the `sandbox`
> - option set to `relaxed` or `false`.
> + This cannot be built from source as it requires entitlements and
> + for that it needs to be code signed. Automatic updates will have
> + to be disabled via preferences instead of at build time.

I wasn't sure how to deal with disabling automatic updates. The setting is stored in `~/Library/Preferences/com.googlecode.iterm2.plist` which is an Apple binary property list. It can be read with `defaults read ...`. When automatic updates are disabled it sets `SUEnableAutomaticChecks = 0;`. I think we would have to include the entire plist file with this set in order to have updates disabled by default which doesn't seem desirable.
