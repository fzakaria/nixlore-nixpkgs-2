From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ledger Live Desktop does not work with Ledger HW devices due to use of fhsUserEnv
Date: Fri, 07 May 2021 07:17:52 +0000
Message-ID: <116361.c834128216@nixpkgs.nixlore.dev>
In-Reply-To: <116361@nixpkgs.nixlore.dev>
References: <116361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116361#issuecomment-834128216
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about the appimage architecture. Why exactly can we not run appimages natively without FhsUserEnv?
Is it just because binaries linking against fhs paths?
In this case we probably could run autoPatchelfHook on the contents of the appimage and produce a new image that links against nix libs.

EDIT: I just tried this. Extracted the appimage contents, patched all binaries, but then when executing ledger-live-desktop, I'm getting:
```
Ledger Live 2.24.0
Trace/breakpoint trap (core dumped)
```

Currently I'm running ledger live via qemu + usb device passthru via `-usb -device usb-host,vendorid=0x2c97`. That works fine.
