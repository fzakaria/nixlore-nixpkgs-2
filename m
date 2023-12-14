From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdoc: init at 1.3.2
Date: Thu, 14 Dec 2023 23:18:22 +0000
Message-ID: <193989.c1856927464@nixpkgs.nixlore.dev>
In-Reply-To: <193989@nixpkgs.nixlore.dev>
References: <193989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193989#issuecomment-1856927464
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I wanted give `hdoc` a try. The package from the upstream flake [doesn't work](https://github.com/hdoc/hdoc/issues/51) so I found this PR. It looks good, however it fails to compile with current nixos-unstable:

    ../subprojects/argparse/argparse.hpp:1167:34: error: 'as_const' is not a member of 'std'; did you mean 'is_const'?

Probably, this would be easy to fix.

However, I quickly tried packaging the current version 1.4.1 and it is problematic because it uses meson wraps, which are [not directly supported in Nix for obvious reasons](https://github.com/hdoc/hdoc/issues/47). This should be fixed in the next release. For now, I tried replacing subprojects with native nixpkgs depencencies and it failed due to spdlog incompatibility (hdoc uses 1.9, while nixpkgs currently have 1.12).

Do you have, by chance, packaged the current version?
