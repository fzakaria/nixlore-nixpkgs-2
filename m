From: "bhoudebert" <bhoudebert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using derrivation output as input Build
Date: Thu, 16 Feb 2023 08:10:04 +0000
Message-ID: <216517.c1432681473@nixpkgs.nixlore.dev>
In-Reply-To: <216517@nixpkgs.nixlore.dev>
References: <216517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216517#issuecomment-1432681473
X-GitHub-Login: bhoudebert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I find, a crappy way I guess by declaring above the megaDoc a new variable

`projectADocPath = projectA.packages.${system}.doc.outPath;` 

and using it directly the buildPhase like this 

`cp -R ${projectADocPath}/documentation/* dist/documentation/projectA`

Not a big fan.
