From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: bootstrap riscv64 (Step 2)
Date: Thu, 02 Dec 2021 20:09:39 +0000
Message-ID: <147942.r821970854@nixpkgs.nixlore.dev>
In-Reply-To: <147942@nixpkgs.nixlore.dev>
References: <147942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147942#pullrequestreview-821970854
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just to confirm that I was able to bootstrap stdenv using the bootstrap tools built by Hydra ([tree](https://github.com/zhaofengli/nixpkgs/tree/2a97d70520591916dc375881bd7e30730f9d0f79)). Let's get this uploaded to `tarballs.nixos.org` :rocket:

bootstrap-files URLs
<pre>
{
  # https://hydra.nixos.org/build/159891432
  # https://cache.nixos.org/2k7r16bgfglv4ygrkmprk611my6n62x7.narinfo
  busybox = import &lt;nix/fetchurl.nix> {
    name = "busybox";
    url = "https://cache.nixos.org/nar/0vs8nzcvmcvi80bi5grzl3vbv97qxxx2yc01rfmlv48zqzp2y90s.nar.xz";
    sha256 = "sha256-b2GRL5S8TvKH0f9IqVIe0WvQfY2Ox3XkcfMsZNNGWD0=";
    unpack = true;
    executable = true;
  };

  # https://hydra.nixos.org/build/159891436
  # https://cache.nixos.org/g9vs803cwl3mx5w2fk0sdfmf977vyp9p.narinfo
  bootstrapTools = import &lt;nix/fetchurl.nix> {
    name = "bootstrap-tools.tar.xz";
    url = "https://cache.nixos.org/nar/0j6rz95gzdissszgn51y50syzh84p8hdhkqdr0sx2s4swrwsgahz.nar.xz";
    sha256 = "sha256-YTZMmHm/Z91IXHzZuMkN/rACorn+cu9IVBNAsDNp6jg=";
    unpack = true;
  };
}
</pre>

Reviewed-by: zhaofengli <zhaofengli@users.noreply.github.com>
