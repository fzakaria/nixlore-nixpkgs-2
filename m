From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox: shared clipboard does not work
Date: Tue, 09 Jun 2020 14:00:24 +0000
Message-ID: <89923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89923
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Copy pasting from host to guest and vice versa is not working on NixOS 20.03. It was working on 19.09. My host system in MacOS; VirtualBox Versions 6.0.16 r135674 (Qt5.6.3) and 6.0.22 r137980 (Qt5.6.3) both exhibit this problem.

I’ve set all of the below in my configuration.nix

```
{
  nixpkgs.config.allowUnfree = true;
  virtualisation.virtualbox.host.enable = true;
  nixpkgs.config.virtualbox.host.enableExtensionPack = true;
}
```

The associated dropdown in the settings pane (“Shared Clipboard”) is set to “Bidirectional”.

Further debugging:

Trying to see what's running:

```
$ ps aux | grep irtual

klaas      870  0.0  0.0 229464   528 ?        S    13:29   0:00 /nix/store/vvjqmj4ghyfdsvh11j0ysnjy7az2hzgl-VirtualBox-GuestAdditions-6.1.6-5.4.43/bin/VBoxClient --seamless
klaas      872  0.0  0.1 361568  2884 ?        Sl   13:29   0:00 /nix/store/vvjqmj4ghyfdsvh11j0ysnjy7az2hzgl-VirtualBox-GuestAdditions-6.1.6-5.4.43/bin/VBoxClient --seamless
klaas      876  0.0  0.0 229464   528 ?        S    13:29   0:00 /nix/store/vvjqmj4ghyfdsvh11j0ysnjy7az2hzgl-VirtualBox-GuestAdditions-6.1.6-5.4.43/bin/VBoxClient --draganddrop
klaas      877  0.3  0.1 362084  2936 ?        Sl   13:29   0:29 /nix/store/vvjqmj4ghyfdsvh11j0ysnjy7az2hzgl-VirtualBox-GuestAdditions-6.1.6-5.4.43/bin/VBoxClient --draganddrop
```

Comparing this with the same command on 19.09 reveals that I'm missing lines for `--display`, `--checkhostversion` and, most tellingly, `--clipboard`

Trying to get it to run:

```
$ /nix/store/vvjqmj4ghyfdsvh11j0ysnjy7az2hzgl-VirtualBox-GuestAdditions-6.1.6-5.4.43/bin/VBoxClient -f --clipboard

Shared Clipboard: Starting X11 event thread
Shared Clipboard: Stopping X11 event thread ... 
Shared Clipboard: X11 event thread terminated successfully
Error connecting to host service, rc=VERR_NOT_IMPLEMENTED
Service terminated abnormally with VERR_NOT_IMPLEMENTED
Running service failed: VERR_NOT_IMPLEMENTED
```

This seems to be the same bug as the following one for Ubuntu:

https://bugs.launchpad.net/ubuntu/+source/virtualbox/+bug/1875160

**Notify maintainers**
@svanderburg  @m-scr @Ma27 @fabian @B4dM4n

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89923
