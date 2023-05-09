From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 09 May 2023 18:59:41 +0000
Message-ID: <229476.c1540732934@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1540732934
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that commit ([7e6631f782a16dcf528679478a9a6a8f71215d6f](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?h=linux-6.1.y&id=7e6631f782a16dcf528679478a9a6a8f71215d6f)) reverts cleanly on 6.3.0 and appears to make xivlauncher build, using something like:

```nix
{
  boot.kernelPatches = [
    {
      name = "mmap-regression.patch";
      patch = pkgs.fetchpatch {
        url = "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/patch/?id=7e6631f782a16dcf528679478a9a6a8f71215d6f";
        sha256 = "sha256-pwtXBd5D8DnHiw64fwamVB06TD0PDnCi+3NH4dgk0N0=";
        revert = true;
      };
    }
  ];
}
```

I don't know whether doing so has bad side-effects, though.
