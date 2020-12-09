From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tldextract: add missing dependency
Date: Wed, 09 Dec 2020 19:48:59 +0000
Message-ID: <106420.c742008110@nixpkgs.nixlore.dev>
In-Reply-To: <106420@nixpkgs.nixlore.dev>
References: <106420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106420#issuecomment-742008110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add ``doCheck = false;`` and pythonImportsCheck.
```
sewer.log
176:Ran 0 tests in 0.000s

python37Packages.tldextract.log
146:Ran 0 tests in 0.000s

python39Packages.tldextract.log
146:Ran 0 tests in 0.000s

python38Packages.tldextract.log
146:Ran 0 tests in 0.000
```
Lexicon fails with:
```
builder for '/nix/store/j56giwlbqz09vmxgxxa2bjpv977rwh2n-lexicon-3.4.3.drv' failed with exit code 1; last 10 log lines:                                                                       Successfully built dns-lexicon                                                                                                                                                              Finished creating a wheel...                                                                                                                                                                Finished executing pipBuildPhase                                                                                                                                                            installing                                                                                                                                                                                  Executing pipInstallPhase                                                                                                                                                                   /build/source/dist /build/source                                                                                                                                                            Processing ./dns_lexicon-3.4.3-py3-none-any.whl                                                                                                                                             Requirement already satisfied: future<1,>=0 in /nix/store/p2ha6p5zlsl571g2f3kn5mhnfganhihh-python3.8-future-0.18.2/lib/python3.8/site-packages (from dns-lexicon==3.4.3) (0.18.2)           ERROR: Could not find a version that satisfies the requirement tldextract<3,>=2 (from dns-lexicon)                                                                                          ERROR: No matching distribution found for tldextract<3,>=2                                                                                                                                cannot build derivation '/nix/store/538229lvxi89a32lq1dj947b1d4c6gdy-env.drv': 1 dependencies couldn't be built                                                                             error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixbuild of '/nix/store/538229lvxi89a32lq1dj947b1d4c6gdy-env.drv' failed
```
