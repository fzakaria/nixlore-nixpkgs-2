From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] libguestfs: unmark broken
Date: Thu, 29 Oct 2020 18:02:21 +0000
Message-ID: <102077.c718925840@nixpkgs.nixlore.dev>
In-Reply-To: <102077@nixpkgs.nixlore.dev>
References: <102077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102077#issuecomment-718925840
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I was able to build `libguestfs-with-appliance` on the latest commit of `release-20.09`, da973f9971ef1a01645214ffa02a6c8d8a453be8, just now.

```
vin@scadrial ~/w/v/n/release-20.09 (release-20.09)> NIXPKGS_ALLOW_BROKEN=1 nix-build -A libguestfs-with-appliance
/nix/store/mb45hrmrzprm07lm1abg5bvmcaba7477-libguestfs-1.40.2
vin@scadrial ~/w/v/n/release-20.09 (release-20.09)> nix path-info -Sh /nix/store/mb45hrmrzprm07lm1abg5bvmcaba7477-libguestfs-1.40.2
/nix/store/mb45hrmrzprm07lm1abg5bvmcaba7477-libguestfs-1.40.2      5.4G
```

and `libguestfs`:

```
vin@scadrial ~/w/v/n/release-20.09 (release-20.09)> NIXPKGS_ALLOW_BROKEN=1 nix-build -A libguestfs
/nix/store/s9s65lm2gsc8plw1y03gml6qnwx860yv-libguestfs-1.40.2
vin@scadrial ~/w/v/n/release-20.09 (release-20.09)> nix path-info -Sh /nix/store/s9s65lm2gsc8plw1y03gml6qnwx860yv-libguestfs-1.40.2
/nix/store/s9s65lm2gsc8plw1y03gml6qnwx860yv-libguestfs-1.40.2      1.4G
```
