From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firejail: Unable to specify ignore-option in firejail.wrappedBinaries extraArgs
Date: Thu, 17 Feb 2022 15:39:21 +0000
Message-ID: <160480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160480
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I would like to use the following option in `firejail.wrappedBinaries` in `extraArgs`:
```
programs.firejail = {
  enable = true;
  wrappedBinaries = {
    librewolf = {
      executable = "${lib.getBin pkgs.unstable.librewolf-wayland}/bin/librewolf";
      profile = "${pkgs.firejail}/etc/firejail/librewolf.profile";
      extraArgs = [ "--ignore=private-dev" ];
    };
  };
};
```
When running the command `librewolf` I get following error:
``` 
Error: please use --profile after --ignore
```
This is because `extraArgs` are appended after the `profile` option. It would be better if we switch the order of these.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Apply following configuration
```
programs.firejail = {
  enable = true;
  wrappedBinaries = {
    firefox = {
      executable = "${lib.getBin pkgs.firefox}/bin/firefox";
      profile = "${pkgs.firejail}/etc/firejail/firefox.profile";
      extraArgs = [ "--ignore=private-dev" ];
    };
  };
};
```
2. Try to execute the command `firefox`
3. It will fail with following error:
``` 
Error: please use --profile after --ignore
```

### Expected behavior
The program should be exectued with `firejail` accepting all `extraArgs`

### Notify maintainers
@peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160480
