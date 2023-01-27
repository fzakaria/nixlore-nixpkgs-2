From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localstack: fix build
Date: Fri, 27 Jan 2023 03:30:22 +0000
Message-ID: <212761.c1405973477@nixpkgs.nixlore.dev>
In-Reply-To: <212761@nixpkgs.nixlore.dev>
References: <212761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212761#issuecomment-1405973477
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to use pythonRelaxDeps, but the following two caused different errors.
`pythonRelaxDeps = true;`
```
> sed: -e expression #1, char 24: unknown option to `s'
> /nix/store/957aa0388ckgn9iw7kqbpn2xy4sqgxq7-python-relax-deps-hook/nix-support/setup-hook:
line 129: pop_var_context: head of shell_variables not a function context
```
`
pythonRelaxDeps = [
  requests
  boto3
  cachetools
 ];
`
```
> Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 157
0: /nix/store/2clg4hzy5s56n40bn4b34lw16zb1aa5d-python3.10-localstack-1.3.1/bin/lo
calstack: Permission denied
```
