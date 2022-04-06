From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Wed, 06 Apr 2022 17:32:28 +0000
Message-ID: <165756.c1090530253@nixpkgs.nixlore.dev>
In-Reply-To: <165756@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#issuecomment-1090530253
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried changing sound backends, I did all and restarted each time too and nothing. Again it might be because I don't have firmware or something

I've added autoPatchElf which might handle it :shrug: LMK

```
skipping /nix/store/39a5nbqpbqgpikvwk2ilcca5w0b2zlrn-ryujinx-1.1.91/lib/ryujinx/runtimes/linux-x86/native/libSDL2.so because its architecture (x86) differs from target (x64)
searching for dependencies of /nix/store/39a5nbqpbqgpikvwk2ilcca5w0b2zlrn-ryujinx-1.1.91/lib/ryujinx/runtimes/linux-x64/native/libSDL2.so
```

If autoPatchElf is a good addition then maybe this PR #167397 would be handy for ignoring libjack, libpulse, libasound required by `libsoundio.so`

```
searching for dependencies of /nix/store/39a5nbqpbqgpikvwk2ilcca5w0b2zlrn-ryujinx-1.1.91/lib/ryujinx/libsoundio.so
    libjack.so.0 -> not found!
    libpulse.so.0 -> not found!
    libasound.so.2 -> not found!
```

so `autoPatchelfIgnoreMissingDeps = true;` would become:
`autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" "libcudart.so.1" ];`

---

As for controllers the settings just shows keyboard 0 and disabled for the current version and 1.1.64 (`nix-shell -p ryujinx -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f8a419ba8fb8418f61d9afb0948eb5af3ead99f0.tar.gz` https://github.com/NixOS/nixpkgs/commit/f8a419ba8fb8418f61d9afb0948eb5af3ead99f0) and even 1.0.7105 (`nix-shell -p ryujinx -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c82b46413401efa740a0b994f52e9903a4f6dcd5.tar.gz`)
