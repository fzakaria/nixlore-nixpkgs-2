From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Tue, 29 Sep 2020 07:11:39 +0000
Message-ID: <97702.c700498333@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-700498333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK maybe I was wrong, let's take another example:

Say a module imported defines:

```nix
systemd.tmpfiles.paths = {
  "/var/lib/mpd/music" = {
    d = {
      mode = "2775";
      user = "mpd";
      group = "syncthing";
    };
  };
};
```

And you want:

```
d /var/lib/mpd/music 2775 mpd syncthing
a /var/lib/mpd/music/ - - - - group:syncthing:rwx,other::rx
a /var/lib/mpd/music/ - - - - default:group:syncthing:rwx,default:other::rx
```

So you write:

```nix
systemd.tmpfiles.paths = {
  "/var/lib/mpd/music" = {
    a = {
      options = [ "group:syncthing:rwx" "other::rx" ];
    };
  };
};
```

Will it merge eventually into this?:

```nix
systemd.tmpfiles.paths = {
  "/var/lib/mpd/music" = {
    a = {
      options = [ "group:syncthing:rwx" "other::rx" ];
    };
    d = {
      mode = "2775";
      user = "mpd";
      group = "syncthing";
    };
  };
};
```

Or will it evaluate to this?:

```nix
systemd.tmpfiles.paths = {
  "/var/lib/mpd/music" = {
    a = {
      options = [ "group:syncthing:rwx" "other::rx" ];
    };
  };
};
```

To my humble experience, it seems like the later will be the final result, since the `"/var/lib/mpd/music"` attribute is overridden, and hence it should replace the previous value of `"/var/lib/mpd/music"`. But, I don't know enough about the merging policies available in the module system to dictate whether the 1st result could be evaluated.
