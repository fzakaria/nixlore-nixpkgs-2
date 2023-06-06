From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-network not active in stage2 when `boot.initrd.network.flushBeforeStage2 = false`
Date: Tue, 06 Jun 2023 18:12:03 +0000
Message-ID: <236146.c1579237718@nixpkgs.nixlore.dev>
In-Reply-To: <236146@nixpkgs.nixlore.dev>
References: <236146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236146#issuecomment-1579237718
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Update from discussion over on matrix)

- systemd-networkd.service is not correctly stopped before switch-root
- It's currently unclear why this happens on some systems and not on others
- Related systemd issue: https://github.com/systemd/systemd/issues/27718, temporary workaround:

Temporary workaround:

```nix
boot.initrd.network.flushBeforeStage2 = false;
boot.initrd.systemd = {
  services.systemd-networkd = {
    before = ["initrd-switch-root.target"];
    conflicts = ["initrd-switch-root.target"];
  };
  sockets.systemd-networkd = {
    before = ["initrd-switch-root.target"];
    conflicts = ["initrd-switch-root.target"];
  };
};
```
