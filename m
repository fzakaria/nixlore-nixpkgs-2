From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall service fails to start at boot when docker is enabled
Date: Wed, 24 Mar 2021 15:12:03 +0000
Message-ID: <117380.c805907452@nixpkgs.nixlore.dev>
In-Reply-To: <117380@nixpkgs.nixlore.dev>
References: <117380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117380#issuecomment-805907452
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it would indeed be best to use the `-w` option in the NixOS module (`Another app is currently holding the xtables lock. Perhaps you want to use the -w option?`).

From `man iptables`:
>        -w, --wait [seconds]
>              Wait for the xtables lock.  To prevent multiple instances of the program from running concurrently, an attempt will be made to obtain an exclusive lock at launch.  By default, the program will
>              exit if the lock cannot be obtained.  This option will make the program wait (indefinitely or for optional seconds) until the exclusive lock can be obtained.

Not sure what the best limit would be but I guess we shouldn't give it more than 60 seconds (maybe 15 or even 30 seconds? - we could try to start with a short limit and still increase it if necessary or even make it configurable).

[The current NixOS module](https://github.com/NixOS/nixpkgs/blob/7865db274bffa497feef0c07aa7d7ace86734561/nixos/modules/services/networking/firewall.nix)

(See also my second suggestion in https://github.com/NixOS/nixpkgs/issues/21974#issue-201614937 (but ignore the rest, unfortunately I never got around to finishing this)).
