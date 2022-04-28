From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: extraApps url file caching error
Date: Thu, 28 Apr 2022 02:53:56 +0000
Message-ID: <170719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170719
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when updating the version of several `services.nextcloud.extraApps` I changed `url` and `version`, but not `sha256`, and `nixos-rebuild switch`[0] actually worked, but used the old `.tar.gz` file.

my best guess is that because `https://github.com/nextcloud/polls/releases/download/v3.6.1/polls.tar.gz` and `https://github.com/nextcloud/polls/releases/download/v3.6.0/polls.tar.gz` both contain the same `polls.tar.gz` file, that some caching or validation is just looking at the file name? and because other apps use the version in the `url`, e.g. `https://github.com/nextcloud-releases/contacts/releases/download/v4.1.0/contacts-v4.1.0.tar.gz`, this only affects some apps.

0] specifically `nixos-rebuild --verbose --target-host root@remotehost --flake './dir#thing' switch`


### Steps to reproduce

have a `services.nextcloud.extraApps` entry that contains an app with a generic `.tar.gz` name, e.g.
```nix
{config, lib, pkgs, ...}: {
  services.nextcloud.extraApps.polls = pkgs.fetchNextcloudApp {
    name = "polls";
    sha256 = "sha256-32w8kx2eS+TpsH4kjGym5JWDjG2h9kX3kEVpfOfUDjQ=";
    url = "https://github.com/nextcloud/polls/releases/download/v3.6.1/polls.tar.gz";
    version = "3.6.1";
  };
}
```
upgrade to the new version, say 3.6.2, and do not change the `sha256`, e.g.
```nix
{config, lib, pkgs, ...}: {
  services.nextcloud.extraApps.polls = pkgs.fetchNextcloudApp {
    name = "polls";
    sha256 = "sha256-32w8kx2eS+TpsH4kjGym5JWDjG2h9kX3kEVpfOfUDjQ=";
    url = "https://github.com/nextcloud/polls/releases/download/v3.6.2/polls.tar.gz";
    version = "3.6.2";
  };
}
```
now run `nixos-rebuild switch`. we would expect this to fail, with a `sha256` got/want error message, since `https://github.com/nextcloud/polls/releases/download/v3.6.1/polls.tar.gz` and `https://github.com/nextcloud/polls/releases/download/v3.6.2/polls.tar.gz` are not the same file, but it succeeds.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170719
