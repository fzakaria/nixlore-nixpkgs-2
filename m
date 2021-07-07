From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Wed, 07 Jul 2021 08:46:41 +0000
Message-ID: <121903.c875415365@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-875415365
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of note: I did my own non-nix build of qemu 5.2 to [test lima](https://github.com/AkihiroSuda/lima/issues/42) because I could not get HVF to operate on 6.0. [UTM](https://github.com/utmapp/UTM) has a properly signed and HVF enabled qemu 6.0 though, so it's possible but I just could not find what makes it fail on my 6.0 as I build it the exact same way as 5.2:

```
$ /opt/qemu-5.2.0/bin/qemu-system-aarch64 -accel help
Accelerators supported in QEMU binary:
hvf
tcg
$ /opt/qemu-6.0.0/bin/qemu-system-aarch64 -accel help
Accelerators supported in QEMU binary:
tcg
```

In both cases [as mentioned here](https://gist.github.com/citruz/9896cd6fb63288ac95f81716756cb9aa) I had to re-sign with the entitlements for some reason:

> For some reason, the qemu binary is modified during make install. You need to resign it with the correct entitlements, otherwise you will get an Unknown Error:
>
> ```
> sudo codesign --entitlements /path/to/qemu/accel/hvf/entitlements.plist --force -s - `which qemu-system-aarch64`
> ```
