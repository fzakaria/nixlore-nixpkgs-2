From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 08 Oct 2020 13:51:58 +0000
Message-ID: <93457.c705583523@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-705583523
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to reproduce on fb6d63f3fdd95a5468d43a0693c8ca7c1894363f, I get:
```
$ nix-shell -p hydra-unstable --run 'NIX_PATH= time hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose'
[…]
[json.exception.type_error.302] type must be string, but is null
```

And when removing the call to `closureInfo` I get:
```
$ nix-shell -p hydra-unstable --run 'NIX_PATH= time hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose'
[…]
error: --- InvalidPath ------------------------------- hydra-eval-jobs
path '/nix/store/vycirqyzd6vf8v4g1bhp4jbx99wn0y6k-nixos-channel-20.09pre56789.gfedcba.drv' is not a valid store path
Command exited with non-zero status 1
19.19user 36.82system 4:13:52elapsed 0%CPU (0avgtext+0avgdata 91472maxresident)k
1186inputs+0outputs (251major+53123minor)pagefaults 0swaps
```
No clue of what I can do to get more feedback on what's going wrong.
