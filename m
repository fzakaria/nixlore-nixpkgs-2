From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS legacy mounting not working after recent version update (zfs: 2.0.0 -> 2.0.1)
Date: Mon, 25 Jan 2021 01:17:11 +0000
Message-ID: <110376.c766480905@nixpkgs.nixlore.dev>
In-Reply-To: <110376@nixpkgs.nixlore.dev>
References: <110376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110376#issuecomment-766480905
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I tried with this overlay:
```nix
self: super: {
  zfs = super.zfs.overrideAttrs (old: {
    extraPatches = (old.extraPatches or [ ]) ++ [
      (super.fetchpatch {
        url =
          "https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch";
        sha256 = "07sx98d422589gxr8wflfpkdd0k44kbagxl3b51i56ky2wfix7rc";
      })
    ];
  });
}
```
Not sure if that's the way to do it, but it didn't work.
