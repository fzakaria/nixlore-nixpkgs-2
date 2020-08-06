From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Thu, 06 Aug 2020 10:56:38 +0000
Message-ID: <94354.c669859055@nixpkgs.nixlore.dev>
In-Reply-To: <94354@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#issuecomment-669859055
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $ grep -r /nix/store/sqsrif6i3ahmfypflwcn2mvd6n7yxbqw-systemd-246-lib /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246
> Binary file /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/libnss_systemd.so.2 matches
> Binary file /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/libsystemd-shared-246.so matches
> Binary file /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/security/pam_systemd.so matches

Those libs already existed in earlier versions but now (probably due to
some refactorings within systemd) have strings referring to the $lib
output:

> $ strings -f /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/libnss_systemd.so.2 /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/libsystemd-shared-246.so /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/security/pam_systemd.so | grep 246-lib
> /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/libnss_systemd.so.2: /nix/store/sqsrif6i3ahmfypflwcn2mvd6n7yxbqw-systemd-246-lib/lib/libnss_systemd.so.2
> /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/libsystemd-shared-246.so: /nix/store/sqsrif6i3ahmfypflwcn2mvd6n7yxbqw-systemd-246-lib/lib/libnss_systemd.so.2
> /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/libsystemd-shared-246.so: /nix/store/sqsrif6i3ahmfypflwcn2mvd6n7yxbqw-systemd-246-lib/lib
> /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/security/pam_systemd.so: /nix/store/sqsrif6i3ahmfypflwcn2mvd6n7yxbqw-systemd-246-lib/lib/libnss_systemd.so.2

- Why do we have libnss_systemd.so.2 both on $out/lib and in $lib/lib?
- We are referring to $lib in $out as you can see above.
- We are referring to $out in $lib in e.g. $lib/lib/libsystemd.so.0.29.0:
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/bin/
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/binfmt.d
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/modules-load.d
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/sysctl.d
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/network
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/system
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/system-generators
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/system-preset
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/system-shutdown
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/system-sleep
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/user
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/user-generators
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/systemd/user-preset
  /nix/store/5wymqk84lk71wbfhlrnk1z6y43cvrr5h-systemd-246/lib/sysusers.d

  These should probalby be moved into the lib output or point towards
  /run/current-system/systemd/lib/systemd/{network,system,system-generators,system-preset,…}
  instead. ? Maybe it is time to rethink the entire split output for
  systemd. It has been a mess for a while and currently everything is
  potentially referring to everything else.
