From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.spacy won't build on Darwin x86
Date: Sat, 30 Apr 2022 19:51:46 +0000
Message-ID: <171055.c1114044632@nixpkgs.nixlore.dev>
In-Reply-To: <171055@nixpkgs.nixlore.dev>
References: <171055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171055#issuecomment-1114044632
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency on parameterizedtestcase is via our currently packaged version of smart-open. Bumping smart-open to 6.0.0 will drop the dependency on parameterizedtestcase, but spacy also depends on pathy which does not yet support smart-open 6.0.0 and will require upstream changes.

https://github.com/RaRe-Technologies/smart_open/releases/tag/v6.0.0
https://github.com/justindujardin/pathy
