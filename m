From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locale problems after recent update
Date: Tue, 25 Jul 2023 14:14:22 +0000
Message-ID: <245393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245393
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I [updated](https://github.com/kurnevsky/nixfiles/commit/267d4b9304710f1a4ef327dfe4d1b8b913df487e) nixpkgs recently and got some strange zsh behavior. I have [quite complex zsh config](https://github.com/kurnevsky/nixfiles/blob/5dc0e0a24d1d0ce537d76e8cafccf862879613b8/modules/common.nix#L69-L89), so I'm not sure how to reproduce it properly yet. But there are some observations:

- it doesn't work properly with starship `right_format` which is RPROMPT:
![Screenshot_20230725_170311](https://github.com/NixOS/nixpkgs/assets/2943605/c5cac9a3-b254-489c-be63-91fa19434878)
Note where is the cursor - it's behind the arrow and once it type anything it overwrites the arrow. Also RPROMPT is not aligned properly - it has too much space at the right border which wasn't the case before.

- tab completion also suffers:
 ![Screenshot_20230725_170747](https://github.com/NixOS/nixpkgs/assets/2943605/1bf8e207-f577-4c60-9ced-a9373eb1b704)
Here I just typed `echo ` and then pressed TAB for completion, and it printed echo at wrong position, making it printed twice (if I press backspaces it just deletes second printed echo and stops).

- And finally remote building doesn't work for me anymore - it just hangs at ssh attempt (I see the established connection on the builder but it does nothing). It might be related to shell, but might be a completely different problem.

### Steps To Reproduce
Steps to reproduce the behavior: not sure yet

### Additional context

I'm filling this issue in a hope that someone might know what has recently changed. Will try to investigate it further and add an additional info here.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.4, NixOS, 23.11 (Tapir)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245393
