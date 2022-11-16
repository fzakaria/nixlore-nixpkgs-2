From: "CGenie" <CGenie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nimble refresh throws errors about invalid certificates
Date: Wed, 16 Nov 2022 06:19:22 +0000
Message-ID: <201456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201456
X-GitHub-Login: CGenie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I install `nim` from upstream repos and I get this error:

```
nimble refresh
Downloading Official package list
       Tip: 1 messages have been suppressed, use --verbose to show them.
     Error: Failed to verify the SSL certificate for https://github.com/nim-lang/packages/raw/master/packages.json
      Hint: Use --noSSLCheck to ignore this error.
```

### Additional context

A recent discussion on Discord

https://discord.com/channels/371759389889003530/753721959308853319/1042028868158099537

revealed that one should use openssl-1.1 instead of 3.x. And indeed, `nix repl` shows this:

```
nix-repl> openssl
«derivation /nix/store/pw9ysk9rzxxqv67cz0jj0b9c78lkqwl9-openssl-3.0.7.drv»

nix-repl> nim     
«derivation /nix/store/c77cnicmvicvs5v908fmvpwhff6j8fqc-x86_64-unknown-linux-gnu-nim-wrapper-1.6.8.drv»
```

I guess with nix this is easy to change.

### Notify maintainers

@shassard @malob @FRidh @ehmry 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-46-generic, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(przemek): `"nixpkgs"`
 - nixpkgs: `/home/przemek/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201456
