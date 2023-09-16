From: "neunenak" <neunenak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonmail-bridge GUI missing
Date: Sat, 16 Sep 2023 19:31:09 +0000
Message-ID: <255523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255523
X-GitHub-Login: neunenak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to run `protonmail-bridge`, I get console error output similar to what is described in https://github.com/NixOS/nixpkgs/issues/241787, i.e. a cli help message and then some error messages, at which point the program quits:

```
❯ nix run nixpkgs#protonmail-bridge
WARN[0002] Failed to get test credentials from keychain  error="exit status 2: gpg: decryption failed: No secret key\n" helper="*pass.Pass"
INFO[0002] Migrating keychain helper                    
WARN[Sep 16 12:26:43.543] The vault is corrupt and has been wiped   
USAGE:
   ProtonMailBridge [global options] command [command options] [arguments...]

COMMANDS:
   help, h  Shows a list of commands or help for one command

GLOBAL OPTIONS:
   --cpu-prof, -p               Generate CPU profile (default: false)
   --mem-prof, -m               Generate memory profile (default: false)
   --log-level value, -l value  Set the log level (one of panic, fatal, error, warn, info, debug)
   --grpc, -g                   Start the gRPC service (default: false)
   --cli, -c                    Start the command line interface (default: false)
   --noninteractive, -n         Start the app in non-interactive mode (default: false)
   --log-imap value             Enable logging of IMAP communications (all|client|server) (may contain decrypted data!)
   --log-smtp                   Enable logging of SMTP communications (may contain decrypted data!) (default: false)
   --help, -h                   show help
ERRO[Sep 16 12:26:43.544] Get "https://proton.me/download/bridge/version_linux.json": context canceled, Attempt 1 
FATA[Sep 16 12:26:43.544] no frontend specified, use --cli, --grpc or --noninteractive 
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix run nixpkgs#protonmail-bridge`

### Expected behavior

I was expecting the behavior I see when I use a non-nixpkgs version of the protonmail-bridge application, namely that a GUI window pop ups inviting me to log in with my protonmail account.

### Notify maintainers

@MrFreezeex 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager"`
 - channels(greg): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/greg/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255523
