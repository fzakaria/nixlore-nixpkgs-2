From: "tyalie" <tyalie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Sat, 16 Mar 2024 21:27:34 +0000
Message-ID: <260962.c2002139443@nixpkgs.nixlore.dev>
In-Reply-To: <260962@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#issuecomment-2002139443
X-GitHub-Login: tyalie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does [this](https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1359371993) approach not work? You would use something like sops-nix to manage `auth.txt`. Agree with SuperSandro it could be better telegraphed.

At least for me, it did not, as the access permissions to `auth.txt` were not right. Or at least I think that was the issue. As far as I know `auth.txt` would by default be stored in a way that only root can read it. This wouldn't be an issue with systemd's `LoadCredential`, if `auth.txt` would be the only one provided to it. `LoadCredential` opens the given file as root and then puts it in a secure, but for the process accessible storage.

As `LoadCredential` has no overview over the existence of `auth.txt`, it won't read that in, so `auth.txt` would still be only readable for `root`. Your usage of `DynamicUser` here I think conflicts with that, as that user won't be able to read `auth.txt`. The only option would be to make `auth.txt` readable for everyone. The machine I was setting this up for allows external ssh access for a selected group, so this wasn't an option.

It was late at night when I set this up, so I'm not 100% sure what steps I took to end up writing the whole config file as a sops-template. But I think we tried the `include` directive.
