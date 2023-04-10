From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-fonts breaks emoji on swaywm
Date: Mon, 10 Apr 2023 04:35:15 +0000
Message-ID: <225541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225541
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This appears to be a regression introduced by c3f650c367b6a1311164e61f9fb5a355f0be63ca.

Installing `google-fonts`, whether alongside `noto-color-emoji` or not, will cause emoji to not display on my swaywm setup.

### Steps To Reproduce

Steps to reproduce the behavior:

1. add `google-fonts` to system packages
2. within swaywm (i haven't tested this with other WMs or DEs), run an application such as bemenu that should display emoji. i've also observed this behavior with dunst and Discord.

try again with `noto-color-emoji` and remove `google-fonts` and the emoji should display as expected.

### Expected behavior

I expect emoji to appear in bemenu and in other applications on swaywm, even with `google-fonts` installed. ideally, it would be nice to just install `google-fonts` and have emoji work (i believe Noto Color Emoji is included in the Google Fonts collection?), but for now, i can only install `noto-color-emoji` and not `google-fonts` if i want emoji to work.

### Screenshots

This is what I'm seeing with `google-fonts` installed. There should be emoji to the left of each entry here.

![20230313-213751](https://user-images.githubusercontent.com/33523827/230824470-81b3409d-9d21-4b41-aa07-d5da87817280.png)

### Additional context

[Original Reddit post](https://www.reddit.com/r/NixOS/comments/11quee3/emoji_have_randomly_stopped_displaying_in_swaywm/)

Here are my [configuration files](https://github.com/muni-corn/dotfiles)

### Notify maintainers

@manveru @laalsaas @SuperSandro2000 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05.20230318.1603d11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(muni): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225541
