From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm is unconditionally installed, even when the boot.initrd.services.swraid.enable is set to false
Date: Wed, 15 Feb 2023 08:59:39 +0000
Message-ID: <215642.c1430970736@nixpkgs.nixlore.dev>
In-Reply-To: <215642@nixpkgs.nixlore.dev>
References: <215642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215642#issuecomment-1430970736
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to follow up and hopefully get this issue moving - is my thinking correct here that the fix would be as simple as adding the `lib.mkIf` check, like so:


```nix
{
    # ... snip ...
    config = {
        environment.systemPackages = lib.mkIf cfg.enable [ pkgs.mdadm ];

        services.udev.packages = lib.mkIf cfg.enable [ pkgs.mdadm ];

        systemd.packages = lib.mkIf cfg.enable [ pkgs.mdadm ];

        # ... snip ...
}
```


If that is the case I am happy to open up a pull request if anyone would be able and willing to review and help merge it.
