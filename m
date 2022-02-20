From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Sun, 20 Feb 2022 15:15:13 +0000
Message-ID: <160417.rc810640848@nixpkgs.nixlore.dev>
In-Reply-To: <160417.rc810640497@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.rc810640497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810640848
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,35 @@
> [...]
> - and available in the expected place. The values of sandboxProfile
> - are copied pretty directly from the MacVim derivation, which
> - is also impure. In order to build you at least need the `sandbox`
> - option set to `relaxed` or `false`.
> + This cannot be built from source as it requires entitlements and
> + for that it needs to be code signed. Automatic updates will have
> + to be disabled via preferences instead of at build time.
>   */

Used in the `installPhase`. I prefer to use let statements as this allows me to get rid of recursive derivations. E.g if you add the `version` to this let statement and apply the suggestion from @SuperSandro2000 you could get rid of the recursive derivation. But this is more a personal preference.
