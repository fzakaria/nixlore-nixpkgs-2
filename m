From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd device-timeout settings are not congruent
Date: Wed, 27 Jan 2021 09:39:44 +0000
Message-ID: <110916.c768161567@nixpkgs.nixlore.dev>
In-Reply-To: <110916@nixpkgs.nixlore.dev>
References: <110916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110916#issuecomment-768161567
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side observation:

Using `nofail`, e.g.

```
    options = [
      "x-systemd.device-timeout=5s"
      "nofail"
    ];
```

makes `nixos-rebuild switch` always succed, independent of the timeout setting. This may be what you want to use if the device may be attached or not at any given time, and you don't want `nixos-rebuild` to fail.

Note that this doesn't simply ignore the timeout error: It also makes that `nixos-rebuild switch` does not wait for the operation to finish, e.g. `nixos-rebuild` terminates, and then 5 seconds (the configured timeout) later `journalctl` shows the timeout as expiring.
