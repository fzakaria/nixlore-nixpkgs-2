From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Tue, 25 Apr 2023 01:09:12 +0000
Message-ID: <121903.c1521021471@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-1521021471
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like the qemu team has figured out those entitlements: https://gitlab.com/qemu-project/qemu/-/issues/1364

nor the homebrew team:

```console
$ codesign -dvv --entitlements - /opt/homebrew/bin/qemu-system-aarch64
Executable=/opt/homebrew/Cellar/qemu/8.0.0/bin/qemu-system-aarch64
Identifier=qemu-system-aarch64-555549440574b530fe373e57b656e842b60b5db4
Format=Mach-O thin (arm64)
CodeDirectory v=20400 size=145333 flags=0x2(adhoc) hashes=4530+7 location=embedded
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements count=0 size=12
[Dict]
        [Key] com.apple.security.hypervisor
        [Value]
                [Bool] true
```

It looks like the processes to gain this entitlement is... not straightforward: https://developer.apple.com/forums/thread/656411

seems to be corroborated by the UTM codebase, whose workaround includes a helper app and some kind of Apple-supplied provisioning profile:

- https://github.com/utmapp/UTM/blob/a0b0ed8fed513a13768b82d3c2fac372fc4c3709/CodeSigning.xcconfig.sample#L41
- https://github.com/utmapp/UTM/issues/3215

So my humble opinion would be to close this as an upstream issue.
