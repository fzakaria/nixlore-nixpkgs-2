From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 12 Jul 2023 08:33:37 +0000
Message-ID: <225513.c1632081792@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1632081792
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my mind, the current approach is nice because you get "list of package names + registry snapshot = reproducible environment," without the need to go through the song and dance of creating `Project.toml`/`Manifest.toml`.

The point is that, if  the registry snapshot is updated on a daily/weekly basis, then in practice you don't get a reproducible environment, but dependencies of the project you are working on will change unexpectedly under your feet.

I like the idea of regular registry updates to get access to new packages, but I also don't like having dependencies of my projects changing at random times. To address this, it would be nice to support `Project.toml + Manifest.toml` files in your project directory. Then you are in control of dependencies of your project. Given that the toml files are generated automatically by `Pkg`, I don't see generating them as tedious. In addition, if you want to share your project (with people not using nixpkgs/NixOS), you'll need to generate them anyway.

> And the natural way to evolve this would be to add constraint support, so "package names with optional constraints + registry snapshot = reproducible environment," which has about the same expressive power as providing a Project.toml, without needing to create one.

That is useful. But the down side is that every Julia project that you clone comes with a `Project.toml` and some also with `Manifest.toml` and having to manually translate the same information in a another format is not very ergonomic.

> If you don't mind pinning these files, why not just pin the registry snapshot? That will keep your versions pinned too and is less verbose.

If you pin the registry, you'll not be able to experiment with or use newer packages, e.g.  in other projects.
