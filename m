From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: Backport fixes to fix regression in nautilus, mutter
Date: Mon, 22 May 2023 05:06:48 +0000
Message-ID: <233345.c1556540576@nixpkgs.nixlore.dev>
In-Reply-To: <233345@nixpkgs.nixlore.dev>
References: <233345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233345#issuecomment-1556540576
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  system.replaceRuntimeDependencies =
    let
      gtk4-10-3 = pkgs.gtk4.overrideAttrs (oldAttrs: {
        patches = (oldAttrs.patches or [ ]) ++ [
          (pkgs.fetchpatch2 {
            url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/4f47683710bbb4b56c286c6ee6a5c394fcf2b755.patch";
            sha256 = "fU9SX8MH37ZN6Ffk/YhYmipTC7+uT9JXnWggArWNkqA=";
          })
          (pkgs.fetchpatch2 {
            url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/b686ce1cb62dba505120e0f1116c516662a06e30.patch";
            sha256 = "0zjY5s+T4CVe3WiowgWE58ruVvqBFUuY2juwBOzMRN4=";
          })
        ];
      });
    in
    (builtins.map
      (output: {
        original = pkgs.gtk4.${output};
        replacement = gtk4-10-3.${output};
      }) [ "out" /* "dev" "devdoc" */ ]);
}
```
