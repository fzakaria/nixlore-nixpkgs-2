From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container: Run containers using unified cgroup hierarchy
Date: Sat, 22 Oct 2022 16:35:03 +0000
Message-ID: <196413.c1287849524@nixpkgs.nixlore.dev>
In-Reply-To: <196413@nixpkgs.nixlore.dev>
References: <196413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196413#issuecomment-1287849524
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that was it. I also noticed this in the code https://github.com/systemd/systemd/blob/7e6821ed4e09d68c45858ba463a013eb7593c2c6/src/nspawn/nspawn.c#L475-L499

But the following is not enough to enable it:
```
containers.${name}.extraFlags = [ "--setenv=SYSTEMD_NSPAWN_UNIFIED_HIERARCHY=1" ];
```

Running `$ SYSTEMD_NSPAWN_UNIFIED_HIERARCHY=1 systemd-nspawn ...` didn't help either, so I'm not sure how you're supposed to use it.

Should we add a symlink as a workaround? I think it'd make sense to fix it for all users of nixos-containers by defining it somewhere around here: https://github.com/NixOS/nixpkgs/blob/0c60d6c5d5ab9e5676726199ac6f4ec2a5134b75/nixos/modules/virtualisation/nixos-containers.nix#L485-L489
