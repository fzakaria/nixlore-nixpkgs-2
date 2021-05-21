From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Fri, 21 May 2021 12:45:48 +0000
Message-ID: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Added [mjolnir](https://github.com/matrix-org/mjolnir), a matrix moderation tool. Can be used together with #123879.

I also added a service definition for `pantalaimon` to be able to join mjolnir to encrypted rooms (which is [recommended by upstream](https://github.com/matrix-org/mjolnir#bot-configuration) for at least the "moderator room").

I copied the descriptions for the various options from upstream.

Example config with pantalaimon:
```nix
{ config, pkgs, ... }: {
  services.mjolnir = {
    enable = true;
    homeserverUrl = "https://matrix.domain.tld";
    #accessTokenFile = "/run/secrets/mjolnir-token";
    pantalaimon = {
      enable = true;
      username = "mjolnir";
      passwordFile = "/run/secrets/mjolnir-password";
    };
    protectedRooms = [
      "https://matrix.to/#/!xxx:domain.tld"
    ];
    managementRoom = "!yyy:domain.tld";
    settings = {
      autojoinOnlyIfManager = true;
      recordIgnoredInvites = true;
      acceptInvitesFromGroup = "+moderators:domain.tld";
    };
  };
}

```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123896
base-commit: 36941818f25feb27700f25ce054322025209e264
