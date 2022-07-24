From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 24 Jul 2022 05:01:18 +0000
Message-ID: <176819.c1193247468@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1193247468
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What will it contain? I think I can add it later on, after this gets merged.

Example:
```
  programs.fastfetch = {
  enable = true;
    settings = {
      color = "cyan";
      kernel-format = "{1} {2}";
      load-user-config = false;
    };
    structure = [ "Title" "Separator" "OS" "Host" "Kernel" ];
  };
```
Result:
```
--structure Title:Separator:OS:Host:Kernel
--color cyan
--kernel-format {1} {2}
--load-user-config false
```

> If you are installing it user-wise and not on entire system, the folder is present in `~/.nix-profile/share/fastfetch/presets`. 

Yes, that's how it works.
If install from `environment.systemPackages`, then additional folders are not installed in system. What affects this, I could not understand. The folder structure is correct, for some reason `share/fastfetch`/`share/neofetch` is ignored.
