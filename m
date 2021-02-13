From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: remove util-linux from build inputs
Date: Sat, 13 Feb 2021 20:06:20 +0000
Message-ID: <113036.c778671071@nixpkgs.nixlore.dev>
In-Reply-To: <113036@nixpkgs.nixlore.dev>
References: <113036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113036#issuecomment-778671071
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original motivation for me is that many darwin tools that are part of util-linux are broken in #105026. The list of things that were needed to build nodejs didn't make sense:

```
  /nix/store/i2fc8lgzxy1bn6dv7rz9fdm3vxcjj4rs-shell_cmds-187-osx-10.11.6.drv
  /nix/store/024q0i9x6ij84zja2gdm9i5s2ydkxadb-hexdump-1003.1-2008.drv
  /nix/store/iay8bxi8id2bm20x7mh47anr5hb0zkdn-diskdev_cmds-593-osx-10.11.6.drv
  /nix/store/173xsqps5i4sc72425aih3igwjxrfwnj-fdisk-1003.1-2008.drv
  /nix/store/5i480ml56y9xz63qgjijkazkx4zbrgm7-umount-1003.1-2008.drv
  /nix/store/fy4c3n2a0g522csi4zysyji3ppigq46l-whereis-1003.1-2008.drv
  /nix/store/rx5nl28zwpf0liz78mkjhwqb5ri34fq1-text_cmds-99-osx-10.11.6.drv
  /nix/store/n6f2q73wx7ls4f1i910c7l4ywbpfzqyj-col-1003.1-2008.drv
  /nix/store/wc6dn7yg1qm5l8p7lwv2sqakqzwr24dm-mount-1003.1-2008.drv
  /nix/store/yxf9f6r8s60yq4whvmiiq70ig25f6189-fsck-1003.1-2008.drv
  /nix/store/zfw0qd3awrq8mb06nh4q77kwxlib2ghf-script-1003.1-2008.drv
  /nix/store/0xhjiqviywa66fxvbc1ncz9d4b7jmjwl-util-linux-1003.1-2008.drv
  /nix/store/3w7r0pnv2jg7gglzqnvsf3kqvcvkhpq8-nodejs-15.7.0.drv
```

Turns out that none of them were really needed after all.
