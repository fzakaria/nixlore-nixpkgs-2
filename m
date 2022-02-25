From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch `bluez` to fix device disconnecting issues.
Date: Fri, 25 Feb 2022 06:41:19 +0000
Message-ID: <117663.c1050570957@nixpkgs.nixlore.dev>
In-Reply-To: <117663@nixpkgs.nixlore.dev>
References: <117663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117663#issuecomment-1050570957
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this fixed? I have random disconnects on my Bluetooth headset with the `unstable` branch.

It should be a new issue, I have rollbacked to an older firmware and it's a workaround.

This version should work just fine.
```nix
self: super:
with super;
{
  firmwareLinuxNonfree = firmwareLinuxNonfree.overrideAttrs (
    _: rec {
      version = "2021-05-11";
      src = fetchgit {
        url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
        rev = "refs/tags/" + lib.replaceStrings [ "-" ] [ "" ] version;
        sha256 = "sha256-vGPty0+ZzGzRbbyVm27nEbdPRtxe88Kh2A3hOpxUsAQ=";
      };
      outputHash = "sha256-yrygxx8Q9/Z1LXkotkWI/N/6W/p+LwbpoX+bYOjiiww=";
    }
  );
}

```
