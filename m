From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writers.writePython3: created script fails to run on MacOS
Date: Wed, 22 Jul 2020 19:16:52 +0000
Message-ID: <93609.c662643993@nixpkgs.nixlore.dev>
In-Reply-To: <93609@nixpkgs.nixlore.dev>
References: <93609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93609#issuecomment-662643993
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @veprbl 

@Lassulus as described in the issues liked above this is generally broken since `writePython3` uses `${python3.withPackages}/bin/python`. which is a bash script, as interpreter which does not work on darwin (and BSD in general). 

I believe a good way to fix it is to use ["${self.bash}/bin/bash ${py}/bin/python"](https://github.com/adrian-gierakowski/nix-writePython3-broken-on-darwin/blob/8c038537a76c484bbd3ece6161b3ec51d85b8038/default.nix#L16) as interpreter (but only if `sdenv.isDarwin == true`). This should not introduce any extra run time dependencies since `bash` is already a dependency of `python3.withPackages`. 

I'm happy to submit a PR
