From: "PhilTaken" <PhilTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sat, 11 Jun 2022 20:57:47 +0000
Message-ID: <175875.c1152996862@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1152996862
X-GitHub-Login: PhilTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nagisa I am encountering the same problem, not sure what is causing it

if you are using serokell's deploy-rs try this for tests:

```
checks = lib.filterAttrs
  (system: _: ! lib.hasInfix "darwin" system)
  (builtins.mapAttrs
    (system: deployLib: deployLib.deployChecks self.deploy)
    deploy-rs.lib);
```
