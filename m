From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: validate kresd extraConfig syntax at build time
Date: Sun, 23 May 2021 15:10:33 +0000
Message-ID: <124155.c846578318@nixpkgs.nixlore.dev>
In-Reply-To: <124155@nixpkgs.nixlore.dev>
References: <124155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124155#issuecomment-846578318
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, no... the problem is that kresd configuration is completely general lua script; it can do basically anything and lua has very permissive syntax (typos in variables are often not an error).  I guess luacheck would help (after setting up) but only a little.

The flexibility sounded nice originally, but practice has shown us that for most people the price is too high, so we (upstream) are in the process of designing a different configuration format.  The plans are to use standard YAML with additional checks, so there it will be much easier and I'll certainly want it for the NixOS service.  (Extra lua without checks should still be possible in some way, if people need something very specific.)
