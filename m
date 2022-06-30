From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Thu, 30 Jun 2022 21:02:21 +0000
Message-ID: <178507.c1171672469@nixpkgs.nixlore.dev>
In-Reply-To: <178507@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#issuecomment-1171672469
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using Discord with OpenASAR is broken:

Interesting, I'm on NixOS unstable (x86-64) locked at `0c4852c7bc40747e734a84a0d234105a4d5c146f` - x86_64. I have  `discord` in the `environment.systemPackages`; I have `discord = super.discord.override { withOpenASAR = true; };` in a `nixpkgs.overlays`; I do have `unzip` in `systemPackages` since that's what I use for extracting zips from CLI.

It does fail to download "the update", but that does not stop it from working.

```
╭─pedrohlc at laptop in /home/pedrohlc
╰─λ nowl discord
[OpenAsar > Init] OpenAsar unstable-2022-06-10
[OpenAsar > Settings] /home/pedrohlc/.config/discord/settings.json {
  BACKGROUND_COLOR: '#202225',
  OPEN_ON_STARTUP: false,
  IS_MAXIMIZED: true,
  IS_MINIMIZED: false,
  openasar: { setup: true, quickstart: true, cmdPreset: 'perf' }
}
[OpenAsar > BuildInfo] { releaseChannel: 'stable', version: '0.0.18' }
[OpenAsar > Modules] Checking
Module ./ElectronTestRpc was not included.
[OpenAsar > AsarUpdate] Updating...
[Error: EROFS: read-only file system, open '/nix/store/iljc9q2f2k5y7an0ddhcwqd0zcsr288i-discord-0.0.18/opt/Discord/resources/app.asar.download'] {
  errno: -30,
  code: 'EROFS',
  syscall: 'open',
  path: '/nix/store/iljc9q2f2k5y7an0ddhcwqd0zcsr288i-discord-0.0.18/opt/Discord/resources/app.asar.download'
} uncaughtException
```

Tested on my desktop too, but the configuration is VERY similar. Is that a fresh install where `~/.config/discord` was empty before?
