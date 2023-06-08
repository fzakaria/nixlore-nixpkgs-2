From: "leg7" <leg7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyd settings can't remap non alpha keys
Date: Thu, 08 Jun 2023 10:09:27 +0000
Message-ID: <236622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236622
X-GitHub-Login: leg7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using services.keyd.settings it's not possible to remap special characters and numbers.

```
error: syntax error, unexpected invalid token

       at /nix/store/gqbz75affx5x5yi6zd4bfwkxdjix4r5r-source/modules/base.nix:137:9:

          136|
          137|         ` = "$";
             |         ^
          138|         1 = "&";
(use '--show-trace' to show detailed location information)
```

### Steps To Reproduce
Code I used:
```
  services.keyd = {
    enable = true;
    ids = [ "03eb:ff01" "0001:0001" ];
    settings = {
      main = {
        capslock = "escape";
        escape = "capslock";

        ` = "$";
        1 = "&";
        2 = "[";
        3 = "{";
        4 = "}";
        5 = "(";
        6 = "=";
        7 = "*";
        8 = ")";
        9 = "+";
        0 = "]";
        - = "!";
        = = "#";

        q = ";";
        w = ",";
        e = ".";
        r = "p";
        t = "y";
        y = "f";
        u = "g";
        i = "c";
        o = "r";
        p = "l";
        [ = "/";
        ] = "@";

        a = "a";
        s = "o";
        d = "e";
        f = "u";
        g = "i";
        h = "d";
        j = "h";
        k = "t";
        l = "n";
        ; = "s";
        ' = "-";

        z = "'";
        x = "q";
        c = "j";
        v = "k";
        b = "x";
        n = "b";
        m = "m";
        , = "w";
        . = "v";
        / = "z";

      };
      shift = {
        ` = "~";
        1 = "1";
        2 = "2";
        3 = "3";
        4 = "4";
        5 = "5";
        6 = "6";
        7 = "7";
        8 = "8";
        9 = "9";
        0 = "0";
        - = "%";
        = = "`";

        ] = "^";
      };
    };
  };
```

### Additional context
Maybe I'm missing something syntax wise?

### Notify maintainers
@woojiq 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.11 (Tapir), 23.11.20230605.7409480`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236622
