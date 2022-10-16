From: "pakaca" <pakaca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreshRSS greader API failing
Date: Sun, 16 Oct 2022 18:41:18 +0000
Message-ID: <196307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196307
X-GitHub-Login: pakaca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The greader API from the [FreshRSS service](https://github.com/NixOS/nixpkgs/pull/190172) fails.

### Steps To Reproduce

1. Enable `services.freshrss`, set a `virtualHost`, `defaultUser` and `passwordFile`.
2. In `services.nginx`, set the virtualHost options `enableACME` and `forceSSL`;

### Behavior

The profile page links to the API url, `https://myserver.xxx/api`, where it reports the address and state of the Google Reader API.
It shows a red cross, no good.

Also, I see the words FAIL and the address reported as `https://myserver.xxx/api/api/greader.php` (note the double api). But @Stunkymonkey [gets a different result](https://github.com/NixOS/nixpkgs/pull/190172#issuecomment-1280024358): while he also sees the red cross, it says OK instead of FAIL, and the address is reported properly with no duplicated "api/api" in it. 

If I navigate to `https://myserver.xxx/api/greader.php` I also see "OK". Yet, I am failing to connect from mobile apps or newsboat, which reports "Authentication failed".


@Stunkymonkey @etu 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11pre417910.26b7e6ab6a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(pakaca): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/pakaca/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196307
