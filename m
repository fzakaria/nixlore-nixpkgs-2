From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite-shell: rename to gnomeExtensions.unite
Date: Sun, 24 Jan 2021 22:29:11 +0000
Message-ID: <109880.c766450796@nixpkgs.nixlore.dev>
In-Reply-To: <109880@nixpkgs.nixlore.dev>
References: <109880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109880#issuecomment-766450796
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, using `self` (i.e. `final` in recemt terminology) would not be correct here. `gitAndTools` uses it because those packages were [moved to top level](https://github.com/NixOS/nixpkgs/commit/3893d6c6d76ca2b51ef3694a6c0f27dc8eb01ef5) so `self` will contain them (along with all other packages).

Moving the extensions to a separate file would be a good improvement as well. And we should probably rename the attribute to `gnome-shell-extensions` or something.

But this looks good to me as is. Thanks.
