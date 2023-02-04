From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Sat, 04 Feb 2023 00:44:33 +0000
Message-ID: <176828.r1283969038@nixpkgs.nixlore.dev>
In-Reply-To: <176828@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#pullrequestreview-1283969038
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Last couple of things that I see.

1. If you're only going to implement `keyFileTimeout` for systemd initrd and not the regular initrd, then there needs to be an assertion like:
    ```
    !config.boot.initrd.systemd.enable -> all (x: x.keyFileTimeout == null) (attrValues luks.devices)
    ```
    i.e. When systemd initrd is not enabled, all devices should not use the unimplemented feature.
2. I'd like to see the two test files unified. We should be testing the same use cases with systemd-initrd as regular initrd. For example, the `nixos/tests/hibernate.nix` file has a `systemdStage1 ? false` argument. And I think it'd be best to use the `bootctl set-default` method of boot entry selection in both cases. We're testing initrd, not grub vs systemd-boot :) Having the test just enter arrow keys seems fragile to me.
