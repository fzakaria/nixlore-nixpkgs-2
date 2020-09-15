From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Tue, 15 Sep 2020 23:20:21 +0000
Message-ID: <98014.c693029069@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693029069
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this is also especially useful for `ungoogled-chromium`, which doesn't use the chrome web store.

However, there is at least one problem with using unpacked extensions like this:  Each chromium extension has a unique "extension id" like `kabgoaeodlokjhpcbkopamcaelaoibpo`. Normally, this extension ID is based on the public key used to sign the `.crx` file.  For unpacked extensions, it is instead based on the sha256 of the path of the extension.  See
https://chromium.googlesource.com/chromium/src/+/refs/tags/86.0.4240.41/chrome/browser/extensions/unpacked_installer.cc#225
https://chromium.googlesource.com/chromium/src/+/refs/tags/86.0.4240.41/components/crx_file/id_util.cc#60

What this means for us is that if there is any change to extension derivation hash in nixpkgs, we'd end up with a different path under `/nix/store`, which would mean a different extension ID.  If these extension IDs change, we'd lose any state associated with them.

It might be possible to patch chromium to generate consistent extension IDs (perhaps by stripping the `/nix/store/<hash>-` prefix off the path and depending only on the derivation name.)
