From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 1.2.1 -> 2.0.1
Date: Sat, 17 Jun 2023 11:44:30 +0000
Message-ID: <238245.c1595720747@nixpkgs.nixlore.dev>
In-Reply-To: <238245@nixpkgs.nixlore.dev>
References: <238245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238245#issuecomment-1595720747
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary doesn't run for `deploy` subcommand.
The update added  `cloud` plugin, which is installed by the `spin` binary at runtime if it detects that it's missing.

```
❯ /nix/store/q8i5r0a5pxyxgkw35cr351zx39a8y37c-fermyon-spin-1.3.0/bin/spin deploy
The `cloud` plugin is required. Installing now.
Plugin 'cloud' was installed successfully!

Description:
	Commands for publishing applications to the Fermyon Cloud.

Homepage:
	https://github.com/fermyon/cloud-plugin
Error: No such file or directory (os error 2)
```

This results in the cloud plugin failing to run.
I will look into packaging the `cloud` plugin in a few days.
