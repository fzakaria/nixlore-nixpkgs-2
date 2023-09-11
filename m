From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Mon, 11 Sep 2023 15:01:19 +0000
Message-ID: <254561.c1714067719@nixpkgs.nixlore.dev>
In-Reply-To: <254561@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#issuecomment-1714067719
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 The telepresence package has gone without updates for over a year as they went through several build processes, each of which would require a refactor of this package.

The app also gets built via make, however, during which, it attempts to download dependencies, which would mean writing a custom build process specifically for nix, instead of using make, which would break the moment they change their internal package build format and require nix package being refactored again.

I can attempt to rewrite the package to do this, however I would very much like to leave it pulling the binary releases.
