From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 02:41:26 +0000
Message-ID: <98014.c693135354@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693135354
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd still like to be able to build (for example) `chromium.withPackages (ps: [ ps.ublock-origin ])`, and then immediately execute it via `./result/bin/chromium`. This built path is not part of any profile (user or system), and if we used `--load-extension` paths referring to `/nix/var/nix/profiles`, it would end up impurely using whatever we currently had in our profile.

Also, those paths depend on things that might change, such as the username or the system profile name (see, for example, the `--profile-name` option of `nixos-rebuild`).  The path could also change if a user moves their chromium package from their system profile to their user profile (or vice-versa)

(_edit: Thanks for the PR by the way. This is definitely a feature I'm interested in as well._)
