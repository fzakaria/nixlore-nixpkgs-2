From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/installation-cd-base:_include_edition_to_?= =?utf-8?q?distinguish_different_=E2=80=A6?=
Date: Sat, 27 Jan 2024 17:10:55 +0000
Message-ID: <233236.c1913263078@nixpkgs.nixlore.dev>
In-Reply-To: <233236@nixpkgs.nixlore.dev>
References: <233236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233236#issuecomment-1913263078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've took a look at the script and the name of the build file is referenced here https://github.com/NixOS/nixos-channel-scripts/blob/074f417efa81a572c2286050deced72e7c826e36/mirror-nixos-branch.pl#L100 and here https://github.com/NixOS/nixos-channel-scripts/blob/074f417efa81a572c2286050deced72e7c826e36/mirror-nixos-branch.pl#L160-L161

The fetched json like this for one of my jobsets

```
{
  "buildmetrics": {},
  "buildoutputs": {
    "out": {
      "path": "/nix/store/8kr4gk1j9fajsr3a920241hw1asmcxhn-nixos-minimal-24.05.20240124.60d8ba2-x86_64-linux.iso"
    }
  },
  "buildproducts": {
    "1": {
      "defaultpath": "",
      "filesize": 1125253120,
      "name": "nixos-minimal-24.05.20240124.60d8ba2-x86_64-linux.iso",
      "path": "/nix/store/8kr4gk1j9fajsr3a920241hw1asmcxhn-nixos-minimal-24.05.20240124.60d8ba2-x86_64-linux.iso/iso/nixos-minimal-24.05.20240124.60d8ba2-x86_64-linux.iso",
      "sha256hash": "6844802f7cbc584139031dce2daf1d26dbce7b76341f6642f45c0b42f17f12e7",
      "subtype": "iso",
      "type": "file"
    }
  },
  "buildstatus": 0,
  "drvpath": "/nix/store/h96c2fnpw3njhzijn805y7f0g4ij1m05-nixos-minimal-24.05.20240124.60d8ba2-x86_64-linux.iso.drv",
  "finished": 1,
  "id": 13033,
  "job": "nixos.iso-minimal.iso",
  "jobset": "nixos-config",
  "jobsetevals": [
    1651,
    1652
  ],
  "nixname": "nixos-minimal-24.05.20240124.60d8ba2-x86_64-linux.iso",
  "priority": 100,
  "project": "project",
  "releasename": null,
  "starttime": 1706141868,
  "stoptime": 1706141875,
  "system": "x86_64-linux",
  "timestamp": 1706140830
}
```

Midway through I noticed that the iso names already match my change and I noticed that it was already injected in releases.nix and with my change that should no longer be necessary and self build isos are also named correct.
