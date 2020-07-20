From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl changes file name
Date: Mon, 20 Jul 2020 08:57:53 +0000
Message-ID: <93520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93520
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When fetchurl get's a single file, it adds it to the nix store with a hash. That makes it hard to work with that file.

When installing it, it will have this messed up name.

**To Reproduce**
Steps to reproduce the behavior:
```
stdenv.mkDerivation rec {
  pname = "agave";
  version = "16";

  src = fetchurl {
    url = "https://github.com/agarick/agave/releases/download/v${version}/Agave-Regular.ttf";
    sha256 = "0hd5l1d91iwkhdy96yljzjxfgyaszs4a0cnj4gs0181skndfwl87";
  };

...
```

```
[davidak@gaming:~]$ tree ~/.nix-profile/share/fonts/
/home/davidak/.nix-profile/share/fonts/
├── opentype -> /nix/store/1sldx0ry67bvr6nk7pblqdyl2yrr6lh1-fira-code-2/share/fonts/opentype
└── truetype
    ├── FiraCode-Bold.ttf -> /nix/store/1sldx0ry67bvr6nk7pblqdyl2yrr6lh1-fira-code-2/share/fonts/truetype/FiraCode-Bold.ttf
    ├── FiraCode-Light.ttf -> /nix/store/1sldx0ry67bvr6nk7pblqdyl2yrr6lh1-fira-code-2/share/fonts/truetype/FiraCode-Light.ttf
    ├── FiraCode-Medium.ttf -> /nix/store/1sldx0ry67bvr6nk7pblqdyl2yrr6lh1-fira-code-2/share/fonts/truetype/FiraCode-Medium.ttf
    ├── FiraCode-Regular.ttf -> /nix/store/1sldx0ry67bvr6nk7pblqdyl2yrr6lh1-fira-code-2/share/fonts/truetype/FiraCode-Regular.ttf
    ├── FiraCode-Retina.ttf -> /nix/store/1sldx0ry67bvr6nk7pblqdyl2yrr6lh1-fira-code-2/share/fonts/truetype/FiraCode-Retina.ttf
    ├── FiraCode-VF.ttf -> /nix/store/1sldx0ry67bvr6nk7pblqdyl2yrr6lh1-fira-code-2/share/fonts/truetype/FiraCode-VF.ttf
    └── g52gpi5z9xy6i40pl20qwiajay2i3rzm-Agave-Regular.ttf -> /nix/store/ybh1bcvfygp3qpg6lxambvzb2cl4gma8-agave-16/share/fonts/truetype/g52gpi5z9xy6i40pl20qwiajay2i3rzm-Agave-Regular.ttf

2 directories, 7 files
```

**Expected behavior**
It would help if fetchurl creates a folder, even for a single file.


**Workaround**

```
  src = fetchurl {
    url = "https://github.com/agarick/agave/releases/download/v${version}/Agave-Regular.ttf";
    downloadToTemp = true;
    recursiveHash = true;
    sha256 = "1d9651khizylqz15ixzyhawyzrl386l1ymsxb76s0j6j2acbhfii";
    postFetch = ''
      install -D $downloadedFile $out/Agave-Regular.ttf
    '';
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93520
