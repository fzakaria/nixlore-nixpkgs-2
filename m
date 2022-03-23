From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Wed, 23 Mar 2022 19:56:13 +0000
Message-ID: <165335.c1076761758@nixpkgs.nixlore.dev>
In-Reply-To: <165335@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#issuecomment-1076761758
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be reasonable to consider renaming 'qwt' on `top-level/all-packages.nix` to be `qwt5`, and moving it to `5.nix`, to help discourage usage of that in favor of the `libsForQt` versions?

Edit: upon further review, I think I'd go further and remove `qwt/qwt5` entirely -- I can't find any derivations that actually use it in favor of `libsForQt`, though `qwt6_qt4` is still used once or twice. 

With that in mind, I will make sure that nothing breaks, and try removing the version 5 `default.nix`, remove that from `all-packages.nix`, and then rename 6.2's `6.nix` to `default.nix`.
