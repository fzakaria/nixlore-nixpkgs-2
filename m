From: "usmcamp0811" <usmcamp0811@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: k0s
Date: Sun, 10 Sep 2023 14:38:14 +0000
Message-ID: <247158.c1712831827@nixpkgs.nixlore.dev>
In-Reply-To: <247158@nixpkgs.nixlore.dev>
References: <247158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247158#issuecomment-1712831827
X-GitHub-Login: usmcamp0811
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the above derivations I was able to get my node to join the cluster but am running into CNI issues trying to get Flannel working... I think. I installed `cni-plugin-flannel` and I'm going down that path to see what I need to do.. 

**EDIT:** I figured out the problem it was a `PATH` issue. I did this and things started working:

```
    systemd.services.k0sworker = {
      description = "k0s - Zero Friction Kubernetes";
      documentation = [ "https://docs.k0sproject.io" ];
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.campground.k0s}/bin/k0s worker --token-file=/config/workertoken";
        Restart = "always";
        Environment = "PATH=/run/wrappers/bin/:$PATH";  # Add this line

      };
      wantedBy = [ "multi-user.target" ];
    };
```

my config is located [here](https://gitlab.com/usmcamp0811/dotfiles/-/blob/958e83070c5d34a19e41d266fefdc49c77625a72/modules/nixos/services/k0sworker/default.nix). I'm still cleaning up and see if there is anything else that was actually required..
