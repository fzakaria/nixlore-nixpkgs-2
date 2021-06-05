From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Sat, 05 Jun 2021 23:18:13 +0000
Message-ID: <114131.c855308952@nixpkgs.nixlore.dev>
In-Reply-To: <114131@nixpkgs.nixlore.dev>
References: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131#issuecomment-855308952
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: The issue was my lack of understanding of how nixos modules work, coupled with how declarative nixos containers work. disabledModules are not passed into the declared containers (which should be expected).

I think I bumped into this issue, is there a workaround?

Neither
```
disabledModules = [ "${modulesPath}/services/web-apps/restya-board.nix" ];
```
```
disabledModules = [ "services/web-apps/restya-board.nix" ];
```
seem to work, and there doesn't seem to be any examples or documentation on how to replace a module in a flaked configuration.

Any ideas?
