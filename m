From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Services keep running after main process exit
Date: Tue, 13 Jun 2023 17:12:00 +0000
Message-ID: <237591.c1589715103@nixpkgs.nixlore.dev>
In-Reply-To: <237591@nixpkgs.nixlore.dev>
References: <237591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237591#issuecomment-1589715103
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


|               | NixOS 23.05 | NixOS unstable |
|---------------|-------------|----------------|
| systemd 253.3 | No bug      | No bug         |
| systemd 253.5 | Bug         | Bug            |
|               |             |                |

Details
### NixOS unstable with systemd 253.5: Bug
```bash

read -d '' src <<'EOF' || true
{
  containers.test = {
    privateNetwork = true;
    config = let
      pkgs_23_05 = import (builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/bb8b5735d6f7e06b9ddd27de115b0600c1ffbdb4.tar.gz";
        sha256 = "0ml0d8vribld3jq4kplzz5k0by1niqc9az5pwqqj64nk7sm4swhz";
      }) {};
    in {
      systemd.package = pkgs_23_05.systemd;
      systemd.services.show-bug = {
        wantedBy = [ "multi-user.target" ];
        script = ''
          /run/current-system/systemd/bin/systemctl --version
          sleep infinity &
        '';
      };
    };
  };
}
EOF
# nixpkgs-unstable 23.05 as of 2023-06-13
rev=7e63eed145566cca98158613f3700515b4009ce3
extra-container shell --nixpkgs-path "fetchTarball https://github.com/NixOS/nixpkgs/archive/$rev.tar.gz" -E "$src" --run c systemctl status show-bug
```
### NixOS 23.05 with systemd 253.3: No bug
```bash

read -d '' src <<'EOF' || true
{
  containers.test = {
    privateNetwork = true;
    config = let
      pkgs_unstable = import (builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/7e63eed145566cca98158613f3700515b4009ce3.tar.gz";
        sha256 = "0xqxx0dn43cllzimpgma72i1rvlrbgdhrcfv45yd27m4yaqybmxy";
      }) {};
    in {
      systemd.package = pkgs_unstable.systemd;
      systemd.services.show-bug = {
        wantedBy = [ "multi-user.target" ];
        script = ''
          /run/current-system/systemd/bin/systemctl --version
          sleep infinity &
        '';
      };
    };
  };
}
EOF
# NixOS 23.05 as of 2023-06-13
rev=bb8b5735d6f7e06b9ddd27de115b0600c1ffbdb4
extra-container shell --nixpkgs-path "fetchTarball https://github.com/NixOS/nixpkgs/archive/$rev.tar.gz" -E "$src" --run c systemctl status show-bug
```
