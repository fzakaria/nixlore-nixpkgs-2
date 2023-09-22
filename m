From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Fri, 22 Sep 2023 02:29:25 +0000
Message-ID: <252348.c1730720098@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1730720098
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I got the system to boot replacing by-uuid with UUID= in the script that generates the initial config but it breaks `systemd-remount-fs` (not a huge problem),  `util-linux` merged bcachefs patches in april which is why we now use by-uuid instead of raw dev numbers, but it's unstable (really only works with an empty file system), so that's why by-uuid works 50% of the time, so we either need to completely replace `util-linux` with the one on master, or patch `systemd` to replace the hard coded reference to mount/umount, neither solution is nice because it requires deep rebuild of the entire OS.

Have to replace `util-linux` so mount can read fstab correctly, it never delegates to the mount wrapper, and `systemd-remount-fs` issues a `mount -oremount /` and I think gets confused. I'm not sure how to debug this to confirm it 100%.

Replacing the symlink can work for single device systems, but I'm unsure what the correct way to manage multi-device systems.

We can also replace `systemd-remount-fs` with our own unit perhaps that uses the patched mount/umount.
