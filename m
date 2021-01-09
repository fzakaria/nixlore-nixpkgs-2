From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd crashed: unable to suspend/shutdown
Date: Sat, 09 Jan 2021 08:47:56 +0000
Message-ID: <108746.c757117854@nixpkgs.nixlore.dev>
In-Reply-To: <108746@nixpkgs.nixlore.dev>
References: <108746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108746#issuecomment-757117854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no I didn't see the error after the second `git checkout`!

If you are running the commit https://github.com/NixOS/nixpkgs/pull/84158/commits/173696f216faa2d3b2504f527fd038c3668cb433, then you are using systemd 247.0:

```
[nix-shell:~/proj/nixpkgs]$ git checkout 173696f216f
HEAD is now at 173696f216f nixos: misc plymouth support

[nix-shell:~/proj/nixpkgs]$ nix-build -A systemd
/nix/store/19b2j9a2k9plk17rqb92cvr5bkjsb011-systemd-247

[nix-shell:~/proj/nixpkgs]$
```

And I believe this is a duplicate of https://github.com/NixOS/nixpkgs/issues/106791 and is fixed by updating your system to some nixpkgs that includes systemd >=247.1.
The corresponding upstream issue would be https://github.com/systemd/systemd/issues/17768
