From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Fri, 13 May 2022 19:55:32 +0000
Message-ID: <171640.c1126409867@nixpkgs.nixlore.dev>
In-Reply-To: <171640@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#issuecomment-1126409867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is weird that `nix-build -E '(import ./. {}).python2.withPackages (pp: [ (pp.pygtk.overrideAttrs (attrs: { outputs = ["out" "dev"]; })) ])'` somehow still includes pkg-config files of transitive dependencies of pygtk.
