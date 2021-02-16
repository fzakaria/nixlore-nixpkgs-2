From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kcmp() system call
Date: Tue, 16 Feb 2021 11:46:18 +0000
Message-ID: <113236.r591146985@nixpkgs.nixlore.dev>
In-Reply-To: <113236@nixpkgs.nixlore.dev>
References: <113236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113236#pullrequestreview-591146985
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't test this but the diff LGTM :)

The current solution by @blitz looks quite elegant to me:
```nix
    criu = if (versionAtLeast version "4.19") then {
      # Unconditionally enabled, because it is required for CRIU and
      # it provides the kcmp() system call that Mesa depends on.
      CHECKPOINT_RESTORE  = yes;
    } else (optionalAttrs (features.criu or false) {
      # For older kernels, CHECKPOINT_RESTORE is hidden behind EXPERT.
      EXPERT              = yes;
      CHECKPOINT_RESTORE  = yes;
    } // optionalAttrs (features.criu_revert_expert or true) {
      RFKILL_INPUT          = option yes;
      HID_PICOLCD_FB        = option yes;
      HID_PICOLCD_BACKLIGHT = option yes;
      HID_PICOLCD_LCD       = option yes;
      HID_PICOLCD_LEDS      = option yes;
      HID_PICOLCD_CIR       = option yes;
      DEBUG_MEMORY_INIT     = option yes;
    });
```

So basically for Linux kernels >= 4.19 we unconditionally set `CHECKPOINT_RESTORE` and for older kernels the behaviour should be unchanged.
(Edit: I think I got it now, I'll have another look.)

Reviewed-by: primeos <primeos@users.noreply.github.com>
