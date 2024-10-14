From: "IamTheCarl" <IamTheCarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Mon, 14 Oct 2024 16:31:57 +0000
Message-ID: <123725.c2411738830@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-2411738830
X-GitHub-Login: IamTheCarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to checkout that PR referencing this issue above. It fixed the issue for me.
Go checkout [the repository itself](https://github.com/NixOS/nixos-hardware) for details but here's a quick summary of how to make it work.

Step 1:
Import modules provided by that repository in your configuration. There are other ways to do this for people who use flakes or channels. See the original repository for details.
```nix
  imports = [
    "${builtins.fetchGit { url = "https://github.com/NixOS/nixos-hardware.git"; }}/raspberry-pi/4"
  ];
```

Step 2:
Enable the Bluetooth patch.
```nix
    # Bluetooth
    hardware.raspberry-pi."4".bluetooth.enable = true;
    hardware.bluetooth =
      {
        enable = true;
        powerOnBoot = true;
      };
```

Your specific Bluetooth device may require additional drivers or permissions. In my case it was a PS4 controller I'm using to drive a robot, so I needed to add the user running my ROS nodes to the `input` group.
