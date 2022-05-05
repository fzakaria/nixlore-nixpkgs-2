From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Thu, 05 May 2022 07:49:19 +0000
Message-ID: <171274.c1118265538@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1118265538
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel many crate maintainers are way too perfectionist, for example, despite all the developer hours that went into this PR, it took the effort within years to be (halfway) merged. [There's always a reason not to merge](https://gist.github.com/ctrlcctrlv/978b3ee4f55d4b4ec415a985e01cb1c9), isn't there?

so ... what is the "perfect" nix code here?

(because "it works" is apparently not enough for nixpkgs)

1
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
2
```nix
{
  src = fetchFromGitLab {
    # https://gitlab.gnome.org/GNOME/gstreamermm
    domain = "gitlab.gnome.org";
    owner = "GNOME";
    repo = "gstreamermm";
    # https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/5
    ref = "heads/wip/jtojnar/build-fixes";
    rev = "89b2ece5cab32b5094686bb96426a004029a9449";
    sha256 = "sha256-b6719eTiBJ21eNA/tgul6GuAkKF0gmsbbG2x9NAtW3s=";
  };
```
3
```nix
{
  src = fetchFromGitLab {
    # https://gitlab.gnome.org/GNOME/gstreamermm
    domain = "gitlab.gnome.org";
    owner = "GNOME";
    repo = "gstreamermm";
    # dear nix reader. beware! this is *unperfect* nix code.
    # this src is an *unmerged* upstream PR
    # and if upstream is in a bad mood, they will delete our patch branch,
    # and our perfect little nix world will collapse
    # https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/5
    ref = "heads/wip/jtojnar/build-fixes";
    rev = "89b2ece5cab32b5094686bb96426a004029a9449";
    sha256 = "sha256-b6719eTiBJ21eNA/tgul6GuAkKF0gmsbbG2x9NAtW3s=";
  };
```
4
```nix
{
  src = fetchFromGitLab {
    # https://gitlab.gnome.org/GNOME/gstreamermm
    domain = "gitlab.gnome.org";
    owner = "GNOME";
    repo = "gstreamermm";
    # base commit of https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/5
    rev = "dfd80ddb4eac02ae6c48a076a9cd9a1dc9e7bed2";
    sha256 = ""; # todo
  };
  patches = [
    # https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/5
    # still not perfect. let's invest another five minutes to refactor the commit hashes
    (fetchpatch "https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/f675074707002c5862fd56b3fb935fa893be9e7a.patch")
    (fetchpatch "https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/5eb8722380d8bb41f7c69fc5cae6bcb42484d926.patch")
    (fetchpatch "https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/89b2ece5cab32b5094686bb96426a004029a9449.patch")
  ];
```
or use the stable tarball as patch base?

or commit the full patch (vs tarball) to nixpkgs? (as i did in my first draft)

or use a library function to make the code look cleaner? (but under the hood, its doing the same nonsense)

or ....

seriously, you guys have waaaay too much time for such nonsense : /
