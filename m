From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Use systemd-growfs for autoResize (Backport of #234877)
Date: Mon, 11 Sep 2023 10:17:32 +0000
Message-ID: <253597.c1713593556@nixpkgs.nixlore.dev>
In-Reply-To: <253597@nixpkgs.nixlore.dev>
References: <253597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253597#issuecomment-1713593556
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anybody finding this PR. You can do this in 23.05

```
  fileSystems."/" = lib.mkIf (
    lib.versionAtLeast config.system.stateVersion "23.05"
    && lib.versionOlder config.system.stateVersion "23.11"
  ) {
    autoResize = lib.mkForce false;
    options = [ "x-systemd.growfs" ];
  };
  ```
