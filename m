From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Fri, 21 Jul 2023 08:57:01 +0000
Message-ID: <244417.rc1270423136@nixpkgs.nixlore.dev>
In-Reply-To: <244417.rc1268714754@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.rc1268714754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1270423136
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
> -  ];
> -  preCheck = ''
> -    eval $(ssh-agent)
> -  '';
> -
> -  passthru.tests = {
> -    version = testers.testVersion { package = radicle-cli; };
> -  };

It tests that the main binary reports a version that is in sync with what is specified in Nix: https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
Concretely, you can this snippet here:
```nix
  passthru.tests = {
    version = testers.testVersion {
      package = radicle-cli;
      version = lib.head (lib.splitString "-" version);
    };
  };
```
