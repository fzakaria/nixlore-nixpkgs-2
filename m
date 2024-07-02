From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Tue, 02 Jul 2024 15:30:30 +0000
Message-ID: <255937.r2154199826@nixpkgs.nixlore.dev>
In-Reply-To: <255937@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#pullrequestreview-2154199826
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just noticed that `fluent-pygments` fails currently:

```
python3.11-fluent-pygments> Running phase: setuptoolsCheckPhase                                                                                                                                                       
python3.11-fluent-pygments> Executing setuptoolsCheckPhase                                                                                                                                                            
python3.11-fluent-pygments> running test                                                                                                                                                                              
python3.11-fluent-pygments> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox
.                                                                                                                                                                                                                     
python3.11-fluent-pygments> /nix/store/9ryla5qrjhmb3nix3cp0n57qx06scgc0-python3.11-setuptools-69.5.1/lib/python3.11/site-packages/setuptools/command/test.py:193: _DeprecatedInstaller: setuptools.installer and fetch
_build_eggs are deprecated.                                                                                                                                                                                           
python3.11-fluent-pygments> !!                                                                                                                                                                                        
python3.11-fluent-pygments>         ********************************************************************************                                                                                                  
python3.11-fluent-pygments>         Requirements should be satisfied by a PEP 517 installer.                                                                                                                          
python3.11-fluent-pygments>         If you are using pip, you can try `pip install --use-pep517`.                                                                                                                     
python3.11-fluent-pygments>         ********************************************************************************
python3.11-fluent-pygments> !!                       
python3.11-fluent-pygments>   ir_d = dist.fetch_build_eggs(dist.install_requires)                          
python3.11-fluent-pygments> /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11: No module named pip
python3.11-fluent-pygments> error: Command '['/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpw4bqqroj'
, '--quiet', 'six']' returned non-zero exit status 1.
```
