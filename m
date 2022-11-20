From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sun, 20 Nov 2022 14:55:25 +0000
Message-ID: <193912.c1321153087@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1321153087
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, could you check if the udev rules from this PR https://github.com/zsa/wally/pull/129 also fixes the issue for you? If yes i would personally prefer to update the zsa package to an unstable version.

For me the training works with  
```
services = {
    udev = {
      extraRules = ''
        SUBSYSTEM=="hidraw", ATTRS{idVendor}=="16c0", TAG+="uaccess"
        SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3297", TAG+="uaccess"
      '';
    };
};
hardware.keyboard.zsa.enable = false;
```

The used rules are basically what the PR does. 
I can do the update PR if you say that you dont have time or dont want to do it.

Also the upstream code uses the `uaccess` stuff, which is the new way to do those accesses in systemd/udev, as far as i understand the docs.
