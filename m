From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Sun, 10 Sep 2023 14:06:02 +0000
Message-ID: <253879.c1712823868@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1712823868
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also since this uses `sharp`, you need `nativeBuildInputs = [ python3 pkg-config ]` and `buildInputs = [ vips ]` as well for it to build. It looks like their install scripts do something funky though so you might need to add a `preInstall` hook or make your own `installPhase` if you can't patch their `package.json` to fix it
