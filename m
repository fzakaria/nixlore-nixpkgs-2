From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lens becomes unresponsive when trying to download logs.
Date: Wed, 19 May 2021 14:23:44 +0000
Message-ID: <123688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123688
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have had a few issues with lens recently, first I couldn't see the logs but removing ~/.config/Lens/extensions fixed it.
On every reboot, I seem to run into though.
```
[Error: EACCES: permission denied, rmdir '/home/teto/.config/Lens/extensions/example-extension/dist'] {
  errno: -13,
  code: 'EACCES',
  syscall: 'rmdir',
  path: '/home/teto/.config/Lens/extensions/example-extension/dist'
}
Trace
    at App.<anonymous> (/nix/store/awpa9hrf7m50zznjhdjg86r93kyh1px2-lens-4.2.4-extracted/resources/app.asar/static/build/main.js:1:189261)
```
Once I was able to see the logs of a pod (can be tricky, you have to go to the pods list and click one button at the top right), I tried to download the logs but then lens becomes unresponsive with the following log.
`
(kontena-lens:2): GLib-GIO-ERROR **: 15:47:30.768: No GSettings schemas are installed on the system
`
Nothing happens and I have to kill lens.

(I've installed lens via nix-env with a rcent nixpkgs 35220510333528e005606552a63a83fcf500db47)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
cc @dbirks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123688
