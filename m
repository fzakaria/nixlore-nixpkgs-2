From: "Green-D-683" <Green-D-683@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluemail install does not create desktop shortcut NixOS
Date: Wed, 30 Aug 2023 21:35:38 +0000
Message-ID: <252443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252443
X-GitHub-Login: Green-D-683
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installed through Nix, Bluemail does not create a desktop shortcut in $out/share/applications. The program can only be run through the terminal by default. The program also fails to load unless the --disable-gpu-sandbox option is used. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Bluemail by adding `environment.systemPackages = [pkgs.bluemail];` to configuration.nix, and rebuild.
2. Look for Bluemail in the Application Launcher - not present
3. Run `bluemail` in terminal - core dumps on gpu process not usable
4. Run `bluemail --disable-gpu-sandbox` in terminal - bluemail opens with the default wayland icon

### Expected behavior
What currently happens is detailed step-by-step above. 

What I'd expect to happen is that a desktop icon is created when I rebuild to install bluemail, and that clicking the application from the Application Launcher opens bluemail without a core dump.

### Additional context
Installing from NixOS-Unstable
Running on Intel UHD Graphics (10th Gen)

### Notify maintainers

@onny 

### Metadata
```console
[user@system:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11.20230830.e7f38be`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252443
