From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ambee: init at 0.2.1
Date: Sat, 12 Jun 2021 12:31:06 +0000
Message-ID: <126326.c860047221@nixpkgs.nixlore.dev>
In-Reply-To: <126326@nixpkgs.nixlore.dev>
References: <126326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860047221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's a Home Assistant dependency and as a dependency it has to be present otherwise users would not be able to use the ambee integration.
> 
> That is not true. It is a pure Python package, Home Assistant will just fetch it from PyPi using pip.
> 

That is sadly not true and probably a large part of the misunderstanding here.

Given that Nix packaging results in immutable output paths, home-assistant simply cannot go around and modify its site-packages by itself. Users need to opt-in to the components at build time and for that to be possible we need to package their individual dependencies into nixpkgs.
