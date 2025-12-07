From: "Likivik" <Likivik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sun, 07 Dec 2025 14:35:39 +0000
Message-ID: <126590.c3622249413@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3622249413
X-GitHub-Login: Likivik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't find any reference to `mkBinaryWrapper` in nix, aside from this very same ticket:

I believe this is what was meant: [makeWrapper](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper)

---
Command to check env variables:
```shell

awk 'BEGIN {
    # Define variables to check
    vars["XDG_DATA_DIRS"]
    vars["XDG_CONFIG_DIRS"]
    vars["QT_PLUGIN_PATH"]
    vars["QML2_IMPORT_PATH"]
    vars["NIXPKGS_QT6_QML_IMPORT_PATH"]

    # Print header row
    printf "%-30s | %s\n", "Environment Variable", "Length"
    printf "-------------------------------|--------\n"

    # Print data rows
    for (v in vars) {
        count = (ENVIRON[v] != "") ? length(ENVIRON[v]) : 0
        # Use %-30s for left alignment in a 30-char field for the name
        # Use %s for the separator and %d for the number
        printf "%-30s | %d\n", v, count
    }
}'
``` 
Environment Variable | Length (with fix) | Length (no fix)
-------------------------------|--------|---------
XDG_DATA_DIRS                  | 1120 | 11041
NIXPKGS_QT6_QML_IMPORT_PATH    | 6221|6221
XDG_CONFIG_DIRS                | 795|795
QML2_IMPORT_PATH               | 717|717
QT_PLUGIN_PATH                 | 6221|6221
