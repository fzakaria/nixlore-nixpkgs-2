From: "neunenak" <neunenak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nitter fails to load any twitter profile
Date: Mon, 27 Jun 2022 04:40:52 +0000
Message-ID: <179286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179286
X-GitHub-Login: neunenak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After enabling the Nitter service on nixos, I can access every part of the site that doesn't involve directly loading a twitter profile. Trying to access a twitter profile URL (e.g. https://nitter.example.com/<twitter-handle>`) completely fails to load in a browser, with no error messages in the nitter systemd service log.

### Steps To Reproduce

Enable `services.nitter` with reasonable settings and try to access a Nitter URL containing a twitter profile (that is, not the default front page URL, which works fine).

### Expected behavior
I expect to be able to access these pages.

### Additional context
I suspect this has to do with the warning message about redis that I am seeing. https://github.com/NixOS/nixpkgs/blame/nixos-unstable/nixos/modules/services/misc/nitter.nix#L350-L352 seems to be an outdated way to kick off a redis process, and I'm seeing a warning about this in the console when I run `colmena apply` to update my remote box.

### Notify maintainers
@erdnaxe

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179286
