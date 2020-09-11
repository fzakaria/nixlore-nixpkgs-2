From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 06:45:28 +0000
Message-ID: <97702.c690909428@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-690909428
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What do I use as an attribute name when I want to do both "d /tmp ..." and "Z /tmp ..."? If I can't use the path as the attribute name then there isn't any sane merging and you're no further ahead than you were with a list.
>
> Good point, never used it with 2 times the same path.
What about using the submodule or list of the submodule? Then we only have a list of we need the path more then once.

I use some tmpfiles rules more then once and for some paths I use different as well. This idea has been bothering me so much that I now suffer from this warning when I `nixos-rebuild switch`:

```
/etc/tmpfiles.d/00-nixos.conf:71: Duplicate line for path "/var/lib/mpd/playlists", ignoring.
```

Generally, the motivation should be to make sure anyone, including services between each other, are capable of overriding rules for certain paths.

> Or you can use /tmp_2 as attribute name and set tmp_2.path = "/tmp"

To answer @aanderse's question, I think we should split the whole attribute set to types, i.e the example should be:

```nix
"d" = {
  "/var/lib/my/path" = {
    mode = " ..";
    user = "...";
    group = "....";
    # ..
  };
"a" = {
  "/var/lib/my/path" = {
     # ...
  };
```
