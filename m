From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Sun, 10 Sep 2023 18:52:13 +0000
Message-ID: <123466.c1712910415@nixpkgs.nixlore.dev>
In-Reply-To: <123466@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#issuecomment-1712910415
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's probably because I'm using system with an old state version: `system.stateVersion = "21.11";` which defaults to `swraid.enable` in a roundabout way:

```nix
# nixos/modules/tasks/swraid.nix
  options.boot.swraid = {
    enable = lib.mkEnableOption (lib.mdDoc "swraid support using mdadm") // {
      default = lib.versionOlder config.system.stateVersion "23.11";
# ...
```
