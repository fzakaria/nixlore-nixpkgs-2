From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security/wrappers: add subfolder
Date: Tue, 06 Dec 2022 11:20:55 +0000
Message-ID: <204768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204768
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add the ability to put file in a subfolder with ability to change permissions?

Example:
```nix
  security.wrappers = {
    tcb_chkpwd = {
      setgid = true;
      owner = "root";
      group = "shadow";
      source = "${pkgs.tcb}/libexec/chkpwd/tcb_chkpwd";
      subfolder = {
        name = "chkpwd";
        owner = "root";
        group = "shadow";
        permissions = "u=rwx,g=x,o="
      };
    };
  };
```

Result:
```
drwx--x--- 2 root chkpwd    60 Dec  6 11:14 /run/wrappers/bin/chkpwd
-rwx--s--x 1 root shadow 17064 Dec  6 08:39 /run/wrappers/bin/chkpwd/tcb_chkpwd
```

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204768
