From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Thu, 20 Jul 2023 17:57:03 +0000
Message-ID: <244417.rc1269792174@nixpkgs.nixlore.dev>
In-Reply-To: <244417.rc1268782030@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.rc1268782030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1269792174
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
> -  preCheck = ''
> -    eval $(ssh-agent)
> -  '';
> -
> -  passthru.tests = {
> -    version = testers.testVersion { package = radicle-cli; };
> -  };
> +  doCheck = false;

Progress: much more tests pass with
```nix
  cargoTestFlags = [ "--workspace" ];
  checkType = "debug";
  nativeCheckInputs = [ git tree ];
```
But there are still [some failures](https://gist.github.com/amesgen/b8feb07a2e85a87b13ba7499f443b2e5) left...
