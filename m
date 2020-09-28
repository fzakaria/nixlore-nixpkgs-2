From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Mon, 28 Sep 2020 20:45:23 +0000
Message-ID: <97702.c700271830@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-700271830
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For one, I think the interface should be
> 
> ```nix
> {
>   systemd.tmpfiles.paths = {
>     "/tmp".d = {
>       mode = "1777";
>       age = "10d";
>     };
> }
> ```

@Infinisil this interface also seemed to me the most straight forward at first, but I _think_, it's not easy (or maybe not even possible?) to make it override-able. Consider what would happen if a service file declares:

```
d /var/lib/mpd/music - mpd syncthing - -
```

And then a user would want to add:

```
a /var/lib/mpd/music/ - - - - group:syncthing:rwx,other::rx
a /var/lib/mpd/music/ - - - - default:group:syncthing:rwx,default:other::rx
```

Hence since the directory's path could be used more then once in `.tmpfiles` files, it shouldn't be the sole "key" which declares a rule for a certain directory, I think.
