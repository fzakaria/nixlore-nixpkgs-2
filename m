From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Mon, 26 Oct 2020 22:17:23 +0000
Message-ID: <101786.c716854308@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-716854308
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that simple unfortunately.

https://source.chromium.org/chromium/chromium/src/+/master:build/config/compiler/pgo/BUILD.gn;l=58 doesn't actually fetch any profile files, it runs the `update_pgo_profiles.py` script with the `get_profile_path` argument, which only gets existing profiles.

To enable fetching profiles https://source.chromium.org/chromium/chromium/src/+/master:DEPS;l=121 can be set to true, which would run the update script at https://source.chromium.org/chromium/chromium/src/+/master:DEPS;l=4961 .
This approach doesn't work on Nix though, since network access is disabled during the configuration and build phase, which is why I ended up with this solution.
