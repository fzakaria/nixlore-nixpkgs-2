From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Mon, 03 Apr 2023 02:40:13 +0000
Message-ID: <219275.c1493558671@nixpkgs.nixlore.dev>
In-Reply-To: <219275@nixpkgs.nixlore.dev>
References: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275#issuecomment-1493558671
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have an issue deriving from this PR: turns out posit doesn't just mirror cran packages, it alters the DESCRIPTION file. This means tarballs from posit have a different hash to what the r-project serves, and as we only update hashes for packages with new versions in our update script, a lot of the hashes in the rPackages tree are now wrong.

I see two options, we either update all hashes to posit hashes now and make the tree consistent, or we shift back to a cran/bioc pure mirror. Any opinions?
