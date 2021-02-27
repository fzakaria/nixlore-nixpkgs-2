From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sat, 27 Feb 2021 12:02:07 +0000
Message-ID: <114523.c787062560@nixpkgs.nixlore.dev>
In-Reply-To: <114523@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#issuecomment-787062560
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I've seen a talk about this a while ago, very cool tool and great to see it getting released and added to nixpkgs!

Unfortunately, can't be cross-compiled due to dependencies not supporting cross compilation :(. Nothing to do about it.

Cross build log
```
rick@nixos-asus:~/tmp/review-poke$ nix build .#pkgsCross.aarch64-multiplatform.poke
error: --- Error --- nix-daemon
builder for '/nix/store/vvaikggwz92z8bmxrg1189z0la0j27p4-expect-5.45.4-aarch64-unknown-linux-gnu.drv' failed with exit code 1; last 10 log lines:
  checking if stty reads stdout... no
  checking if running Solaris... no
  checking for memmove... yes
  checking for sysconf... yes
  checking for strftime... yes
  checking for strchr... yes
  checking for timezone... yes
  checking for siglongjmp... yes
  checking for memcpy... yes
  checking if WNOHANG requires _POSIX_SOURCE... configure: error: Expect can't be cross compiled
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/7rdv71km193rfv2811a802i2kasl1gpn-dejagnu-1.6.2-aarch64-unknown-linux-gnu.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/vjbap3pn7lxnrbkc39q0nlzahm52cycv-poke-1.0-aarch64-unknown-linux-gnu.drv' failed to build
```
