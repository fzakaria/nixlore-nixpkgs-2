From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hypnotix: providers not saved to disk
Date: Mon, 17 Jul 2023 18:17:31 +0000
Message-ID: <244020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244020
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A newly added provider is not persisted to disk, which means that I need to add the provider each time I start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add new provider
2. Choose Type: Xtream API and fill in credentials, leave EPG empty
3. Use provider
4. Close program
5. Start hypnotix again, provider gone.

### Expected behavior
The provider is persisted.

### Additional context
Logs:
```
$ hypnotix                                                                                                                                                                                                  [6/4655]
Free-TV: 1047 channels, 57 groups, 0 series, 173 movies
Loading providers...
Free-TV: Getting playlist...
Free-TV: Checking playlist...
Free-TV: Loading channels...
Loading providers...
Free-TV: Downloading playlist...

(hypnotix.py:489633): dconf-WARNING **: 20:09:17.735: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
4194304 bytes
Free-TV: Checking playlist...
Free-TV: Loading channels...
Free-TV: 1047 channels, 57 groups, 0 series, 175 movies
XTREAM `New provider` Loading Channels
Loaded 117 Live Groups in 0.254 seconds
Loaded 12776 Live Streams in 1.027 seconds
Loaded 38 VOD Groups in 0.326 seconds
Loaded 21595 VOD Streams in 1.273 seconds
Loaded 11 Series Groups in 0.254 seconds
Loaded 4201 Series Streams in 1.414 seconds
 - Skipped 1 unprintable Series streams

(hypnotix.py:489633): dconf-WARNING **: 20:09:40.598: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
CHANNEL: '<CHANNEL>' (http://...)
Cannot load libcuda.so.1
```
Closed and then started:
```
$ hypnotix
Free-TV: 1047 channels, 57 groups, 0 series, 175 movies
Loading providers...
Free-TV: Getting playlist...
Free-TV: Checking playlist...
Free-TV: Loading channels...

```
### Notify maintainers
@dotlambda @bobby285271

### Metadata

Hypnotix version: 3.5
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11pre503663.2de8efefb6c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(thall): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244020
