From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NOT A NIXPKGS BUG nor the cause of any failure stdenv: `pop_var_context: head of shell_variables not a function context`
Date: Sun, 05 Nov 2023 13:16:24 +0000
Message-ID: <214822.c1793734783@nixpkgs.nixlore.dev>
In-Reply-To: <214822@nixpkgs.nixlore.dev>
References: <214822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214822#issuecomment-1793734783
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue as of today. I'm recompiling `nnn` to change shortcuts (that's how it is done). When invoking `grep` in the `postInstall` hook, I have the mentioned issue. I have had issues with `grep` (and the very same error message) in other derivations, too. This has probably nothing to do with `grep`. I just happen to use it regularly.
```nix
{ pkgs ? import
    (builtins.fetchTarball {
      # Descriptive name to make the store path easier to identify
      name = "nixpkgs-master-20231105";
      url = "https://github.com/nixos/nixpkgs/archive/58f5915144db73dca5f9f879b3dfef0e9ed6462e.tar.gz";
      # Hash obtained using `nix-prefetch-url --unpack <url>`
      sha256 = "04snlm8kp0z383aprs5m54s88684i8dnhhdmngmb2a4zr9cvq9wh";
    })
    { }
}:

{
  nnn = pkgs.nnn.overrideAttrs (oldAttrs: {
    postPatch = ''
      # Switch ';' and ','.
      sed -i "s/{ ',',            SEL_MARK },/{ ';',            SEL_MARK },/" src/nnn.h
      sed -i "s/{ ';',            SEL_PLUGIN },/{ ',',            SEL_PLUGIN },/" src/nnn.h
    '';

    postInstall = ''
      output=$($out/bin/nnn -K 2>&1)
      # grep -Fq "collision" - <<< "$output" # && (echo "$output" ; exit 1)
    '';
  });
}

```
```bash
❯ nix build -L --keep-failed -f nnn.nix
nnn> unpacking sources
nnn> unpacking source archive /nix/store/5p2sb2b74fidvacqanna899piadqbi33-source
nnn> source root is source
nnn> patching sources
nnn> applying patch /nix/store/x0sxh8jgppkixiz5sjxyyyg9bcsqq89r-darwin-fix-file-mime-opts.patch
nnn> patching file src/nnn.c
nnn> Hunk #1 succeeded at 519 (offset 11 lines).
nnn> updateAutotoolsGnuConfigScriptsPhase
nnn> configuring
nnn> no configure script, doing nothing
nnn> building
nnn> build flags: SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash PREFIX=\$\(out\)
nnn> gcc  -std=c11 -Wall -Wextra -Wshadow -O3 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -I/nix/store/2kridj093jlhc9x1y5nvn4j35lgigzid-ncurses-6.4-dev/include  -o nnn  src/nnn.c -lreadline -L/nix/store/qzrp68dizk4fsiab5cfscv1ja00h5frn-ncurses-6.4/lib -lncursesw -lpthread
nnn> installing
nnn> install flags: SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash PREFIX=\$\(out\) install install-desktop
nnn> install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/bin
nnn> install -m 0755 nnn /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/bin
nnn> install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/man/man1
nnn> install -m 0644 nnn.1 /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/man/man1
nnn> install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/applications
nnn> install -m 0644 misc/desktop/nnn.desktop /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/applications
nnn> install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/scalable/apps
nnn> install -m 0644 misc/logo/logo.svg /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/scalable/apps/nnn.svg
nnn> install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/64x64/apps
nnn> install -m 0644 misc/logo/logo-64x64.png /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/64x64/apps/nnn.png
nnn> /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
note: keeping build directory '/tmp/nix-build-nnn-4.9.drv-9'
error: builder for '/nix/store/q50nzz3ayvjd3cav15mls4528cyx3rwb-nnn-4.9.drv' failed with exit code 1;
       last 10 log lines:
       > install -m 0755 nnn /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/bin
       > install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/man/man1
       > install -m 0644 nnn.1 /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/man/man1
       > install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/applications
       > install -m 0644 misc/desktop/nnn.desktop /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/applications
       > install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/scalable/apps
       > install -m 0644 misc/logo/logo.svg /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/scalable/apps/nnn.svg
       > install -m 0755 -d /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/64x64/apps
       > install -m 0644 misc/logo/logo-64x64.png /nix/store/rzlvrvgcsy1l9y7krp3wdwrn8cd5inwz-nnn-4.9/share/icons/hicolor/64x64/apps/nnn.png
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/q50nzz3ayvjd3cav15mls4528cyx3rwb-nnn-4.9.drv'.
```
