From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Wed, 24 Jun 2020 19:09:25 +0000
Message-ID: <91424.c649011578@nixpkgs.nixlore.dev>
In-Reply-To: <91424@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#issuecomment-649011578
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@i077 I didn't get the kernel panic. Wild shot into the blue: Try booting into a more recent kernel ;-)

However, the test fails, as `rclone` isn't in `$PATH`:

```
server: must succeed: /nix/store/m7zgfvbqs31bnzadpgxiqh088zfmfx28-restic-0.9.6/bin/restic -r /tmp/restic-backup -p /nix/store/9qx02d6lfmfp3jkfbnylgx9r4ir5yl44-password snapshots -c | grep -e "^1 snapshot"
(0.73 seconds)
server: must succeed: /nix/store/m7zgfvbqs31bnzadpgxiqh088zfmfx28-restic-0.9.6/bin/restic -r rclone:local:/tmp/restic-rclone-backup -p /nix/store/9qx02d6lfmfp3jkfbnylgx9r4ir5yl44-password snapshots -c | grep -e "^1 snapshot"
server # Fatal: unable to open repo at rclone:local:/tmp/restic-rclone-backup: cmd.Start: exec: "rclone": executable file not found in $PATH
server: output:
error: command `/nix/store/m7zgfvbqs31bnzadpgxiqh088zfmfx28-restic-0.9.6/bin/restic -r rclone:local:/tmp/restic-rclone-backup -p /nix/store/9qx02d6lfmfp3jkfbnylgx9r4ir5yl44-password snapshots -c | grep -e "^1 snapshot"` failed (exit code 1)
cleaning up
killing server (pid 9)
```

I believe we want to prefix `PATH` with `${rclone}/bin`, like we do with `borg` and `${openssh}/bin`.
