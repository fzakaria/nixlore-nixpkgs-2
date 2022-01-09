From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Slim down iso_gnome output size
Date: Sun, 09 Jan 2022 02:20:52 +0000
Message-ID: <154064.c1008214718@nixpkgs.nixlore.dev>
In-Reply-To: <154064@nixpkgs.nixlore.dev>
References: <154064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154064#issuecomment-1008214718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird, the changes actually seem to increase the image size. On merge base (d53d2147eff16f01b2345d4afed2de362979f551), I get

```ShellSession
$ nix path-info -Sh /nix/store/ln8wwyy7l0yqcrgandgcc2x55dv2nad7-squashfs.img
/nix/store/ln8wwyy7l0yqcrgandgcc2x55dv2nad7-squashfs.img	   2.0G

$ nix path-info -S /nix/store/ln8wwyy7l0yqcrgandgcc2x55dv2nad7-squashfs.img
/nix/store/ln8wwyy7l0yqcrgandgcc2x55dv2nad7-squashfs.img	 2140045744
```

so about 3 MB increase. I guess that is just noise.
