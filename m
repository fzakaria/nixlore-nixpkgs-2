From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: add licensing details
Date: Wed, 14 Jun 2023 09:50:14 +0000
Message-ID: <146392.c1590867928@nixpkgs.nixlore.dev>
In-Reply-To: <146392@nixpkgs.nixlore.dev>
References: <146392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146392#issuecomment-1590867928
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran fossa against the project and it didn't really like that. I guess I was under the false impression that fossa would be able to handle things pretty well. It does seem fairly flexible in being able to correct false positives and (usually) see why some result appeared but the results weren't great. I guess it works better on projects that have dependency files e.g. Cargo.lock, package-lock.json

It either saw EnglishWords.txt mentions coveralls or some of the extenrnal submodules have coveralls badges in their readme & ran via travis so fossa pulled in GPLv3

![image](https://github.com/NixOS/nixpkgs/assets/9866621/c9dc4591-38a3-4e44-b0b0-3fdc00c74ccf)

I'm not sure what about "coveralls.io" made it think GPLv3 considering the backend seems to be closed source & their client tools seem to be MIT lol

Edit: ok I think it took `./external/api-doc-tools/external/SharpZipLib/appveyor.yml:  - cmd: packages\coveralls.io.1.3.4\tools\coveralls.net.exe --opencover Documentation\opencover-results-release.xml` and thought it was this nuget lib which is GPLv3 https://www.nuget.org/packages/coveralls.io/1.3.4
