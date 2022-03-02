From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Wed, 02 Mar 2022 03:53:05 +0000
Message-ID: <147503.c1056140974@nixpkgs.nixlore.dev>
In-Reply-To: <147503@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#issuecomment-1056140974
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the feedback. It looks like `pkgconf` is using `removeReferencesTo` in its `postFixup` phase to remove some unneeded references in its binaries & libraries. `removeReferencesTo` has a setup hook on aarch64-darwin which will redo the codesigning in the _`fixupPhase`_.

The `removeReferencesTo` script is meant to correct the signature automatically. The hook configuration is internal to `removeReferencesTo`, though the name is a bit confusing. There's a bug in the script itself which doesn't apply the fixupHooks to all of the modified files, which let the pkgconf library slip through without being fixed up. I've made https://github.com/NixOS/nixpkgs/pull/162447 to fix it.
