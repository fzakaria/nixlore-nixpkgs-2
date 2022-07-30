From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 21:55:18 +0000
Message-ID: <183960.c1200300404@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200300404
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm at a bit of a loss...

You can see the error message here: https://github.com/NixOS/nix/blob/17e54a602ef2a767ae3fe5d8789bc4658f439c37/src/nix-env/nix-env.cc#L230

The strace unfortunately doesn't help that much given that the error message isn't captured.

Though that does point to your users service manager as a possible culprit, but we could have also found that by simply having a look at the relevant part of the activation script:
```
 grep -A5 reloading.user /run/current-system/bin/switch-to-configuration                                                                                                                                                23:45:35
    print STDERR "reloading user units for $name...\n";

    system("/nix/store/6jzkd30lalckhd2p9wj9a595xkq26p92-shadow-4.11.1-su/bin/su", "-s", "/nix/store/lj2bdg618093ny9505d0nzzjdq0fwp8a-bash-5.1-p16/bin/sh", "-l", $name, "-c",
           "export XDG_RUNTIME_DIR=/run/user/$uid; " .
           "$cur_systemd/systemctl --user daemon-reexec; " .
           "$new_systemd/bin/systemctl --user start nixos-activation.service");
```

Late night edit: you might also want to check that the contents of your nix store isn't in a bad state with something like `nix-store --verify --check-contents`.
