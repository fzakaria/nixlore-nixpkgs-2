From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invidious: Crash when adding more than 1 user
Date: Thu, 13 Oct 2022 08:30:17 +0000
Message-ID: <195779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
User creation is broken: Invidious creates misnamed material views in the database leading to a crash.
More precisely, creating a first user works, but a crash happens when creating a second user:
```
relation "subscriptions_" already exists (PQ::PQError)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `services.invidious.enable = true;` in your configuration
2. Open your invidious instance in your browser
3. Create a first account
4. Logout, and create a second account
--> It crashes with the following error message

### Expected behavior
- No crash happen
- Two material views have been properly created, named `subscriptions_SHA_EMAIL_1` and `subscriptions_SHA_EMAIL_2` instead of a single one named `subscriptions_`.

### Screenshots
![image](https://user-images.githubusercontent.com/33058747/195544217-c0237868-7e0b-446a-a63a-3e74a04378f2.png)


### Additional context
I opened an issue upstream: https://github.com/iv-org/invidious/issues/3344
The maintainer suggested to try with a newer version of invidious.

### Notify maintainers
@infinisil @sbruder 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.11 (Raccoon), 22.11.20221012.4820e2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195779
