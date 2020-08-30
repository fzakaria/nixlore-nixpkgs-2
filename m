From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 30 Aug 2020 19:07:49 +0000
Message-ID: <89775.c683458037@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-683458037
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, the license hashes are unnecessary to input manually anymore, so you can delete them from your shell.nix! Instead, we now provide extraLicenses, which is a list of license names. By default, `android-sdk-license` is accepted if you set `accept_license = true`. There's `android-sdk-preview-license` too if anyone's using the preview SDK; this has to be manually added.

We now extract the licenses from the repo XML, whitespace munge them so the hash is correct, and put them in repo.json. The license hashes are produced from the SHA1 of the legalese for you using builtins.hashString and written out via pkgs.writeText before being linked with the rest of the SDK, which should be exactly how Android Studio works.
