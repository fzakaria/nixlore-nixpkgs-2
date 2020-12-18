From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Fri, 18 Dec 2020 00:34:36 +0000
Message-ID: <107126.c747792958@nixpkgs.nixlore.dev>
In-Reply-To: <107126@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#issuecomment-747792958
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running "nixpkgs-review pr 107126" on my linux box: the only 3 things failing are missing downloads, so those should be broken in master as well.

```
$ nix-env -f /home/marc/.cache/nixpkgs-review/pr-107126/nixpkgs -qaP --xml --out-path --show-trace --meta
57 packages updated:
aliza aucdtect bluejeans clair clickshare-csc1 clmagma createrepo_c cups-gutenprint-binary Dell diamond diffoscope doodle drawio dtrx ec2-utils epm epson epson-inkjet-printer-workforce epson_201207w flatpak-builder gnunet gnunet-gtk hpmyroom hydra intel-ocl iscan libextractor libmodulemd libmodulemd libmodulemd libmodulemd libsane-dsseries libsolv megacli mkl nice-dcv-client nix-template-rpm perl5.30.3-RPM2 perl5.32.0-RPM2 postscript-lexmark python3.7-mkl-service python3.7-osc python3.8-mkl-service python3.8-osc python3.9-mkl-service python3.9-osc python38Packages.rpm (4.15.1 → 4.16.1.2) python37Packages.rpm (4.15.1 → 4.16.1.2) python39Packages.rpm (4.15.1 → 4.16.1.2) rpm (4.15.1 → 4.16.1.2) rpm-ostree rpmextract scaleft snowsql vdr-xineliboutput vk-messenger yandex-disk

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/marc/.cache/nixpkgs-review/pr-107126/build.nix
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
builder for '/nix/store/w8l2wyy84x4678p3ak3kd9jahp7aq3zm-aliza.rpm.drv' failed with exit code 1; last 7 log lines:
  
  trying https://drive.google.com/uc?export=download&id=1nggavPhY_633T-AW9PdkcAgbWtzv3QKG
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
  error: cannot download aliza.rpm from any mirror
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
builder for '/nix/store/40bmlpyjsczfaisp2n6gx412j00shdhp-aucdtect-0.8-2.i586.rpm.drv' failed with exit code 1; last 10 log lines:
  Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
    0     0    0     0    0     0      0      0 --:--:--  0:02:10 --:--:--     0
  curl: (28) Failed to connect to www.true-audio.com port 80: Connection timed out
  Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
    0     0    0     0    0     0      0      0 --:--:--  0:02:11 --:--:--     0
  curl: (28) Failed to connect to www.true-audio.com port 80: Connection timed out
  Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
    0     0    0     0    0     0      0      0 --:--:--  0:02:11 --:--:--     0
  curl: (28) Failed to connect to www.true-audio.com port 80: Connection timed out
  error: cannot download aucdtect-0.8-2.i586.rpm from any mirror
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
builder for '/nix/store/j53rvaij45cz3sidjc0inrvqlfviqmlp-diamond_3_10-base_x64-111-2-x86_64-linux.rpm.drv' failed with exit code 1; last 10 log lines:
  ***
  Unfortunately, we cannot download file diamond_3_10-base_x64-111-2-x86_64-linux.rpm automatically.
  Please go to http://www.latticesemi.com/view_document?document_id=52180 to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 diamond_3_10-base_x64-111-2-x86_64-linux.rpm
  or
    nix-prefetch-url --type sha256 file:///path/to/diamond_3_10-base_x64-111-2-x86_64-linux.rpm
  
  ***
  
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/v0pczqj8dc4sv2fxcqrkqqym6zaq69i0-aliza-1.98.32.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/3jfcvjlbsmvjs0bbbm9jdc9yi7qj96b5-aucdtect-0.8-2.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/inw22di8lk8z5ak77fr8rxk94wcfqa7s-diamond-3.10.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
3 dependencies of derivation '/nix/store/fdrc6lk6dkz9cw25vr2c8pmpz0nmv55v-env.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/107126

3 packages failed to build:
aliza aucdtect lattice-diamond

53 packages built:
bluejeans-gui clair clickshare-csc1 clmagma createrepo_c dell-530cdn diffoscope doodle drawio dsseries dtrx ec2-utils epkowa epm epson-201106w epson-workforce-635-nx625-series epson_201207w flatpak-builder gnunet gnunet-gtk gutenprintBin hpmyroom hydra-unstable intel-ocl libextractor libmodulemd libsolv megacli mkl nice-dcv-client nix-template-rpm perl530Packages.RPM2 perl532Packages.RPM2 postscript-lexmark python37Packages.libmodulemd python37Packages.mkl-service python37Packages.osc python37Packages.rpm python38Packages.libmodulemd python38Packages.mkl-service python38Packages.osc rpm python39Packages.libmodulemd python39Packages.mkl-service python39Packages.osc python39Packages.rpm rpm-ostree rpmextract scaleft snowsql vdrPlugins.xineliboutput vk-messenger yandex-disk
```
