From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add avahi-discover
Date: Fri, 16 Apr 2021 15:57:02 +0000
Message-ID: <118657.c821275198@nixpkgs.nixlore.dev>
In-Reply-To: <118657@nixpkgs.nixlore.dev>
References: <118657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118657#issuecomment-821275198
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems impossible since avahi needs gtk3 to build avahi-discover-standalone cf https://github.com/lathiat/avahi/blob/f060abee2807c943821d88839c013ce15db17b58/configure.ac#L1275.

And gtk3 is built with cups on linux : https://github.com/NixOS/nixpkgs/blob/4fc9a95b48b394c9cbbbc05ca965aaeb2a93b76a/pkgs/development/libraries/gtk/3.x.nix#L43 (I take for granted that you are on linux)

Finally, cups depends on avahi on linux cf https://github.com/NixOS/nixpkgs/blob/c457d983c7b2ced3ced60787ff34fbacdbc613ab/pkgs/misc/cups/default.nix#L52.

The circular graph has been closed.
