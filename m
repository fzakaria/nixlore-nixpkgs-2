From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Wed, 11 May 2022 13:25:47 +0000
Message-ID: <171274.c1123760407@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1123760407
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then I would suggest to use master plus that patch.

that's what i'm doing in
```nix
{
  src = fetchFromGitLab {
    # https://gitlab.gnome.org/GNOME/gstreamermm
    domain = "gitlab.gnome.org";
    owner = "GNOME";
    repo = "gstreamermm";
    # https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/5
    rev = "89b2ece5cab32b5094686bb96426a004029a9449";
    sha256 = "sha256-b6719eTiBJ21eNA/tgul6GuAkKF0gmsbbG2x9NAtW3s=";
  };
```
(and i dont see why `fetchFromGitLab` + `fetchpatch` + `fetchpatch` + `fetchpatch` would make this "better")

> testing the runtime is on my todo list ...
```
$ nix-review pr 171274

4 packages built:
gst_all_1.gstreamermm mapmap obs-studio-plugins.obs-gstreamer subtitleeditor
```
these apps build and run: `subtitleeditor` `mapmap` `obs`

subtitleeditor looks broken, as it starts an external video player
but that is expected, as subtitleeditor has no internal video player
(that's why i switched to the [gaupol subtitle editor](https://github.com/milahu/nur-packages/tree/master/pkgs/gaupol))

`mapmap` and `obs` run, but i cannot test, as i have no webcam

> This is what I've tested on my side: [delroth@a9f5b7d](https://github.com/delroth/nixpkgs/commit/a9f5b7dbfe16c81a026946f2c9931479be31171d)

also builds and runs
```
$ nixpkgs-review wip -r https://github.com/delroth/nixpkgs -b gstreamermm-build-fix
```
does not build `subtitleeditor` (or any other child packages) &rarr; nix-shell
```nix
# shell.nix
{ pkgs ? import <nixpkgs> {} }:
let
gstreamermm = pkgs.gst_all_1.gstreamermm.overrideAttrs (old: {
  # https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1119011973
  patches = [
    # For GCC11 compatibility.
    (pkgs.fetchpatch {
      url = "https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/37116547fb5f9066978e39b4cf9f79f2154ad425.patch";
      sha256 = "sha256-YHtmOiOl4POwas3eWHsew3IyGK7Aq22MweBm3JPwyBM=";
    })
  ];
});
in
pkgs.mkShell {
buildInputs = with pkgs; [
  (subtitleeditor.override { gst_all_1 = pkgs.gst_all_1 // { inherit gstreamermm; }; })
];
}
```
