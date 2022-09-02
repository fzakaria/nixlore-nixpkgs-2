From: "douglastofoli" <douglastofoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 does not build because it cannot access a <source> deb
Date: Fri, 02 Sep 2022 00:28:53 +0000
Message-ID: <186805.c1234938918@nixpkgs.nixlore.dev>
In-Reply-To: <186805@nixpkgs.nixlore.dev>
References: <186805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186805#issuecomment-1234938918
X-GitHub-Login: douglastofoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I created an overlay and my installation worked. But Insync doesn't start yet using `insync start.`. Using `insync show` after start I receive `Insync doesn't seem to be running. Start it first.`

```
{
  nixpkgs.overlays = [
    (self: super: {
      insync-v3 = super.insync-v3.overrideAttrs (_: {
        version = "3.7.11.50381";

        src = builtins.fetchurl {
          url = "https://cdn.insynchq.com/builds/linux/insync_3.7.11.50381-focal_amd64.deb";
          sha256 = "14vm7nck0rnnxz6mpzx2cclycbyj1s4rc3rwwjk4yx8m1y6i91jv";
        };
      });
    })
  ];
}

```
