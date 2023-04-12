From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Wed, 12 Apr 2023 21:24:37 +0000
Message-ID: <223382.c1505969266@nixpkgs.nixlore.dev>
In-Reply-To: <223382@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#issuecomment-1505969266
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I've adopted most of the recommendations but just for context: this is mostly refactoring, moving code from one file to another. 
Why did I do that ? I was asked to help with playwright in nix by colleagues and I found the whole thing confusing. from my understanding the top-level package called playwright is not the "standard" one but the python module, which also packages browsers but not exactly as playwright expects them. My colleagues work with chrome so I haven't tested firefox. Basic tests with chrome worked fine but I stilly worry that this may fail in some cornercase without playwright's custom patches. In which case I will have a look again (and https://github.com/NixOS/nixpkgs/pull/197899/files is interesting in that regard). 
To sum up, moving this part of the code out of the python package makes it clearer that it is not tied to the python package (rather the opposite) and it made it easier for me to experience with the original @playwright/test node package (as the version is tied to the node package version too). 
I would have liked to update @playwright/test too but it takes 5 or 6 hours regenerating the node package set while node2nix works out of the box on it.
