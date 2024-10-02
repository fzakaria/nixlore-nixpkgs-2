From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam client Asian fonts issue
Date: Wed, 02 Oct 2024 04:52:00 +0000
Message-ID: <178121.c2387621192@nixpkgs.nixlore.dev>
In-Reply-To: <178121@nixpkgs.nixlore.dev>
References: <178121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178121#issuecomment-2387621192
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non of the solutions mentioned here worked for me... I even cleared the fonts cached of steam and the system. What did work was adding this to my configuration.nix

```
environment.systemPackages = with pkgs; [
    (pkgs.steam.override {
      extraPkgs = pkgs: [
        pkgs.noto-fonts-cjk
        # Include other fonts or packages if necessary
      ];
    })
  ];
```

Yes I know that's not how you install steam and it seems superfluous, but it is the only thing that worked.

Proof:
![image](https://github.com/user-attachments/assets/be111cfc-e6a1-4781-901e-43905f8606a6)
