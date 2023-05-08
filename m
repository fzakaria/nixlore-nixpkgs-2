From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.0.1 -> 5.1.1
Date: Mon, 08 May 2023 08:13:27 +0000
Message-ID: <228372.c1537942826@nixpkgs.nixlore.dev>
In-Reply-To: <228372@nixpkgs.nixlore.dev>
References: <228372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228372#issuecomment-1537942826
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see errors when using nixpkgs-review, even though the resulting binary seems to work fine:
```
shell ❯ nixpkgs-review pr 228372                                                                                                                                                                              impure ❄ nixpkgs-review
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/228372/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 7 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (7/7), 1.04 KiB | 56.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   4dc8a5c2dcb8..70260851695c  master                -> refs/nixpkgs-review/0
   7e07464c250c..293ca686108c  refs/pull/228372/head -> refs/nixpkgs-review/1
$ git worktree add /home/pinpox/.cache/nixpkgs-review/pr-228372/nixpkgs 70260851695cf34b28d9598281ad40e29e5c5f73
Preparing worktree (detached HEAD 70260851695c)
Updating files: 100% (34955/34955), done.
HEAD is now at 70260851695c Merge pull request #230614 from r-ryantm/auto-update/hyprpaper
$ git merge --no-commit --no-ff 293ca686108c85dc0b2e78f661e32593db595088
Automatic merge went well; stopped before committing as requested
$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/pinpox/.cache/nixpkgs-review/pr-228372/build.nix
error: builder for '/nix/store/gzmgm87l0vpp7hx124zsk7i4mmra7kzi-yubioath-flutter-helper-6.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > installing
       > Executing pipInstallPhase
       > /build/source/helper/dist /build/source/helper
       > Processing ./authenticator_helper-0.1.0-py3-none-any.whl
       > Requirement already satisfied: zxing-cpp in /nix/store/lj52z8f3cmlll6bl6sgrmwvi7kcn0a3a-python3.10-zxing_cpp-1.4.0/lib/python3.10/site-packages (from authenticator-helper==0.1.0) (1.4.0)
       > Requirement already satisfied: Pillow<10.0.0,>=9.1.1 in /nix/store/wlxwmws43ip275736j306shg3nqzjlyd-python3.10-pillow-9.4.0/lib/python3.10/site-packages (from authenticator-helper==0.1.0) (9.4.0)
       > Requirement already satisfied: mss in /nix/store/s15nvvsrimzaf09il7c6vmjc3gj9qgwr-python3.10-mss-7.0.1/lib/python3.10/site-packages (from authenticator-helper==0.1.0) (7.0.1)
       > ERROR: Could not find a version that satisfies the requirement yubikey-manager==5.0.1 (from authenticator-helper) (from versions: none)
       > ERROR: No matching distribution found for yubikey-manager==5.0.1
       > 
       For full logs, run 'nix log /nix/store/gzmgm87l0vpp7hx124zsk7i4mmra7kzi-yubioath-flutter-helper-6.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/shnypvlwppqnp38r6iv7cav1w37h4wgg-yubioath-flutter-6.1.0-dart-deps-list.json.drv' failed to build
error: 2 dependencies of derivation '/nix/store/njpcfabwa2clcwq2afmak0s6m5jvps4d-yubioath-flutter-6.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xzdmgkszgc2a2dff51gjk4dkw40pz4vh-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/228372

2 packages failed to build:
yubioath-flutter yubioath-flutter.debug

3 packages built:
gen-oath-safe yubikey-manager yubikey-manager.dist

error: build log of '/nix/store/njpcfabwa2clcwq2afmak0s6m5jvps4d-yubioath-flutter-6.1.0.drv!*' is not available
error: build log of '/nix/store/s3iwzlf3a88qpc4gcx83fbj0wfa0h8v3-yubioath-flutter-6.1.0' is not available
error: build log of '/nix/store/njpcfabwa2clcwq2afmak0s6m5jvps4d-yubioath-flutter-6.1.0.drv!*' is not available
error: build log of '/nix/store/6h42c1l08c1bvykdiqcarnlj9b9kl81w-yubioath-flutter-6.1.0-debug' is not available
$ /nix/store/rn5l7fpw7gb0qrn6kgbcypikimaqqf9g-nix-2.13.3/bin/nix-shell /home/pinpox/.cache/nixpkgs-review/pr-228372/shell.nix
```
