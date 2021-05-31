From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Mon, 31 May 2021 15:45:47 +0000
Message-ID: <124961.c851568765@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851568765
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `importCargoLock` eliminates the need for a `cargoHash`, but it relies on IFD from the source tree.

You can include the `Cargo.lock` file in the repository where you do the `importCargoLock` (which is often the main projects repository), no IFD needed. Sure, if you do something like

```nix
cargoLock = {
  lockFile = ${src}/Cargo.lock;
};
```

Then that's IFD, but if the file is provided in the repository, then it's not using IFD:

```nix
cargoLock = {
  lockFile = ./Cargo.lock;
};
```
