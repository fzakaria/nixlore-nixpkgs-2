From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_nzbget_21.1_=E2=86=92_21.4-rc2?=
Date: Tue, 18 Jul 2023 10:20:10 +0000
Message-ID: <244142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244142
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... about 8 months ago nzbget development officially stopped, here's the announcement: https://www.reddit.com/r/usenet/comments/z62skp/nzbget_development_officially_abandoned/
The github repository have since been archived: https://github.com/nzbget/nzbget

So that branch of nzbget is officially abandoned and shouldn't be carried by nix.

However, there's an upside as well, there's a fork: https://github.com/nzbget-ng/nzbget

It seems to be actively maintained.

I also seem to have started to have issues with 21.1 since tonight:
```
Jul 18 00:03:02 usenet systemd[1]: Starting NZBGet Daemon...
Jul 18 00:03:02 usenet systemd[1]: Started NZBGet Daemon.
Jul 18 00:03:02 usenet nzbget[49780]: [INFO] nzbget 21.1 server-mode
Jul 18 00:03:02 usenet nzbget[49780]: *** buffer overflow detected ***: terminated
Jul 18 00:03:02 usenet systemd[1]: nzbget.service: Main process exited, code=dumped, status=6/ABRT
Jul 18 00:03:02 usenet systemd[1]: nzbget.service: Failed with result 'core-dump'.
Jul 18 00:03:02 usenet systemd[1]: nzbget.service: Scheduled restart job, restart counter is at 6.
Jul 18 00:03:02 usenet systemd[1]: Stopped NZBGet Daemon.
Jul 18 00:03:02 usenet systemd[1]: nzbget.service: Start request repeated too quickly.
Jul 18 00:03:02 usenet systemd[1]: nzbget.service: Failed with result 'core-dump'.
Jul 18 00:03:02 usenet systemd[1]: Failed to start NZBGet Daemon.
```
I haven't tried the fork yet, however it seems like the way forward.

- Package name: nzbget
- Latest released version: 21.4-rc1

- Current version on the unstable channel: 21.1
- Current version on the stable/release channel: guessing the same

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

I have managed to build it using the following overrides:
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      nzbget = super.nzbget.overrideAttrs (oa: {
        pname = "nzbget-ng";
        version = "21.4-rc1";
        src = pkgs.fetchurl {
          url = "https://github.com/nzbget-ng/nzbget/archive/refs/tags/v21.4-rc1.tar.gz";
          hash = "sha256-3zOJen/OzxUtWPtwX2HzLfn2+SpFuvnkH/KbojFGgWg=";
        };
        patches = [];
        prePatch = ''
          sed -i 's/AC_INIT.*/AC_INIT( nzbget, m4_esyscmd_s( echo 21.4-rc1 ) )/' configure.ac
        '';
        buildInputs = [ pkgs.libcap ] ++ oa.buildInputs;
        nativeBuildInputs = [ pkgs.autoreconfHook ] ++ oa.nativeBuildInputs;
      });
    })
  ];
}
```
**Notify maintainers**
@pSub

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244142
