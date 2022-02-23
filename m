From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 17:43:10 +0000
Message-ID: <161003.c1049042210@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1049042210
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that Element starts but doesn’t work for me. The problem is Element’s GitHub authentication flow expects to be able to invoke an `element:` scheme, but `desktopToDarwinBundle` doesn’t implement schemes or mime types currently. If no one else is looking into that, I can take a stab at it in another PR.

There’s also (probably) a code-signing issue on aarch64-darwin. By default, ad hoc signatures use the binary’s name as the identifier. However, for app bundles, macOS will use both the binary’s identifier and the one defined in `Info.plist` when interacting with TCC prompts. specifically, the setting that gets saved in your privacy settings uses the bundle identifier while the one that is checked uses the binary’s.

For an example of how this can be a problem, try running iTerm from nixpkgs on aarch64-darwin. Every time you go to a protected directory (like `~/Desktop`), it will prompt you for access. This is especially annoying if you use fish. Since we control the bundle identifier here, it should be possible to work around that problem by resigning the bundle with its identifier.
