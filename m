From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rl2009.xml: Mention wrapMpv's new interface
Date: Wed, 10 Jun 2020 10:55:11 +0000
Message-ID: <89208.c641924643@nixpkgs.nixlore.dev>
In-Reply-To: <89208@nixpkgs.nixlore.dev>
References: <89208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89208#issuecomment-641924643
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch if you'll apply that diff and run:

```
nix-build -A mpv-with-scripts
```

You should be able to get a working mpv wrapper. But if you will add this overlay to your nixpkgs' config:

```nix
self: super:

{
  test-mpv-with-scripts = super.mpv-with-scripts.override {
    scripts = [ super.mpvScripts.mpris ];
  };
}
```

And run:

```
nix-build -A test-mpv-with-scripts
```

You should be able to see that:

```
cat result/bin/mpv | grep mpris.so
```

is empty - meaning the `.override` wasn't applied.
