From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 29 Jul 2021 11:46:47 +0000
Message-ID: <119942.c889049698@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-889049698
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed self to be more overlay-like. The final package is in `self.public`.

This is implemented in 45503359684baa1efd5d145a29e35c431f9f7b74 (stdenv.mkDerivation: Make self more overlay-like; use self.public). Performance should be similar, because the changes are minimal: 1 extra let binding. The extra `//` isn't accessed in current use of `mkDerivation`.
