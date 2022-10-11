From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: krisp module doesn't load
Date: Tue, 11 Oct 2022 10:29:43 +0000
Message-ID: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Discord has supported Krisp audio filtering for about 2 months now on GNU/Linux. The problem is that Krisp module simply doesn't load if we're using Discord from nixpkgs. It works on all my machines when I install Discord from Flatpak.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env --install discord
2. discord
3. Check voice settings or stdout

### Expected behavior
Krisp should be available

### Screenshots
On the left - discord from nixpkgs
On the right - discord-canary from flathub
![image](https://user-images.githubusercontent.com/44725111/195065381-4d74beee-7c2a-4ac6-a370-7e1d8a3548eb.png)

### Additional context
I have OpenAsar installed but I tried without it and it's still not loading. Friend has also suggested that probably Discord expects some more standard paths but Krisp is being loaded from home directory. eg. `./.config/discord/0.0.20/modules/discord_krisp` so it shouldn't be a problem.

**nixpkgs discord log**:
```
[OpenAsar > Init] OpenAsar unstable-2022-10-02
[OpenAsar > Settings] /home/nat/.config/discord/settings.json {
  DANGEROUS_ENABLE_DEVTOOLS_ONLY_ENABLE_IF_YOU_KNOW_WHAT_YOURE_DOING: true,
  IS_MAXIMIZED: false,
  IS_MINIMIZED: true,
  WINDOW_BOUNDS: { x: 661, y: 271, width: 1280, height: 720 },
  openasar: { setup: true, cmdPreset: 'perf' },
  trayBalloonShown: true
}
[OpenAsar > BuildInfo] { releaseChannel: 'stable', version: '0.0.20' }
[OpenAsar > Modules] Checking
Optional module ./ElectronTestRpc was not included.
[OpenAsar > Modules] Checking
[OpenAsar > AsarUpdate] Removed
[OpenAsar > Settings] Saved
```

**flathub discord log**:
```
[OpenAsar > Init] OpenAsar nightly-c72f1a3
[OpenAsar > Settings] /home/nat/.var/app/com.discordapp.DiscordCanary/config/discordcanary/settings.json {
  openasar: { setup: true, noTyping: true },
  SKIP_HOST_UPDATE: true,
  IS_MAXIMIZED: false,
  IS_MINIMIZED: false,
  WINDOW_BOUNDS: { x: 720, y: 389, width: 1617, height: 885 },
  trayBalloonShown: true
}
[OpenAsar > BuildInfo] { releaseChannel: 'canary', version: '0.0.139' }
[OpenAsar > Modules] Checking
Optional module ./ElectronTestRpc was not included.
WEIGHT /home/nat/.var/app/com.discordapp.DiscordCanary/config/discordcanary/0.0.139/modules/discord_krisp/NC_small_8k.thw
WEIGHT /home/nat/.var/app/com.discordapp.DiscordCanary/config/discordcanary/0.0.139/modules/discord_krisp/NC_small_16k.thw
WEIGHT /home/nat/.var/app/com.discordapp.DiscordCanary/config/discordcanary/0.0.139/modules/discord_krisp/c6.s.f.27f1a3.thw
WEIGHT /home/nat/.var/app/com.discordapp.DiscordCanary/config/discordcanary/0.0.139/modules/discord_krisp/VAD_weight.thw
[OpenAsar > Modules] Checking
[OpenAsar > AsarUpdate] Updating...
[OpenAsar > Settings] Saved
```

### Notify maintainers
@devins2518 @artturin @infinidoge

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.71-hardened1, NixOS, 22.11 (Raccoon), 22.11.20221008.c592415`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195512
