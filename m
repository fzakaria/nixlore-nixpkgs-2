From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build meson-built derivations (nix build permission denied errors)
Date: Mon, 08 Mar 2021 23:29:38 +0000
Message-ID: <115018.c793167718@nixpkgs.nixlore.dev>
In-Reply-To: <115018@nixpkgs.nixlore.dev>
References: <115018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115018#issuecomment-793167718
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally figured this out. NixOS will fail in fun ways if your /tmp dir is set to mount with 'noexec' see https://github.com/NixOS/nix/issues/157, https://github.com/CaptainSpof/dotfiles/commit/ddbfce1ff75ca7ccffb9c7a2e2a3009fdcd916b9, and https://github.com/mesonbuild/meson/issues/5765 and which lead me to the path to get this fixed
