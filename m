From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jitsi-meet: updated prosody, support secure domain setup and Excalidraw whiteboards
Date: Sun, 03 Sep 2023 00:14:56 +0000
Message-ID: <227588.c1703970193@nixpkgs.nixlore.dev>
In-Reply-To: <227588@nixpkgs.nixlore.dev>
References: <227588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227588#issuecomment-1703970193
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't review the code too carefully, but I tested the secure domain part of the PR with `pkgs.applyPatches`:
```nix
    # ...
    patches = [
        # jitsi prosody config
        (builtins.fetchurl {
          url = "https://github.com/NixOS/nixpkgs/pull/227588/commits/8224ddeae18dce3dae92ccc0daaa082f8085b4bc.patch";
          sha256 = "sha256-3WFWh/G4fRNLr/DgiAA3xfy98KWRqUslezFRDdDBRjk=";
        })

        # jitsi-excalidraw package
        (builtins.fetchurl {
          url = "https://github.com/NixOS/nixpkgs/pull/227588/commits/2465ddb85b90d1f06e888dcc3473aeaae13cbd5f.patch";
          sha256 = "sha256-upnTJh6uZuHXuAdvVHhCVATEBDcLR+LEVvVZO2/Gt18=";
        })

        # jitsi excalidraw module
        (builtins.fetchurl {
          url = "https://github.com/NixOS/nixpkgs/pull/227588/commits/84ab09c3b12ce4691b8ab5a2c48b8a8801f1d72a.patch";
          sha256 = "sha256-Ci8uedbgHn2sEKxHW7Vdx2BgPw4tKQuAmcl7mWkT8yM=";
        })

        # jitsi secure domain
        (builtins.fetchurl {
          url = "https://github.com/NixOS/nixpkgs/pull/227588/commits/1f438f858fea2cb895c337ff22e5d9c199e31176.patch";
          sha256 = "sha256:16r2yd4fpsf5jqdrwfw14nip00r5aq32cdwrwfd7x45j8asfh90a";
        })
      ];
  # ...
  services.jitsi-meet = {
    enable = true;
    hostName = "meet.${domain}";

    config.hosts.domain = "meet.${domain}";
    config.hosts.anonymousdomain = "meet.${domain}";
    config.enableWelcomePage = false;

    nginx.enable = true;
    prosody.enable = true;
    secureDomain.enable = true;
  };
```
- [x] Upon entering a new room, a login prompt appears
- [x] Using credentials created with `prosodyctl register ...` does allow to create a room
- [x] Anonymous users face no issue entering existing rooms

@camillemndn anything that in your opinion prevents this PR (or the secure domain bit) from being merged?
