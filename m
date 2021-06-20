From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Sun, 20 Jun 2021 15:20:24 +0000
Message-ID: <108824.c864570274@nixpkgs.nixlore.dev>
In-Reply-To: <108824@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#issuecomment-864570274
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is definitely using KParts to embed KMail: When I just built `kontact` from the commit specified above (based on unstable), it failed to load the KMail part with this error:

`Cannot load part for Mail.
Cannot load library /home/spiollinux/.nix-profile/lib/qt-5.15.2/plugins/kmailpart.so: (/nix/store/z3lf066csyma75624syd2vcklry8vqhd-glib-2.68.2/lib/libgobject-2.0.so.0: undefined symbol: g_memdup2)`

So for proper testing, I might need to overlay the whole KDE ecosystem. Or backport your changes.
