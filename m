From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Tue, 08 Nov 2022 15:20:14 +0000
Message-ID: <176691.c1307388215@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#issuecomment-1307388215
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They run as `DynamicUser` now. You can add extra groups to dynamic users:

```nix
services.github-runners.foo.serviceOverrides = {
 SupplementaryGroups = [ "docker" ];
};
```
