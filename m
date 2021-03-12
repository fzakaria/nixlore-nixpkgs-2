From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Fri, 12 Mar 2021 16:16:40 +0000
Message-ID: <111975.c797594269@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-797594269
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, seems to work just fine with the fat jar:
```console
$ java -jar bazel-bin/src/tools/execlog/parser_deploy.jar --log_path ~/sandbox/haskell-bazel-nix-template/exec-1.log | head
command_args: "/nix/store/ijfv8z733l3kwzigvvilc21hpyqqvvd5-bash/bin/bash"
command_args: "-c"
command_args: "source external/bazel_tools/tools/genrule/genrule-setup.sh; cp xmobar/paths.in bazel-out/k8-fastbuild/bin/xmobar/Paths_xmobar.hs"
environment_variables {
  name: "PATH"
  value: "/home/claudio/.rbenv/shims:/home/claudio/.rbenv/bin:/home/claudio/.jenv/shims:/home/claudio/.rbenv/shims:/home/claudio/.rbenv/bin:/home/claudio/.local/bin:/home/claudio/bin:/home/claudio/.local/bin:/run/wrappers/bin:/home/claudio/.nix-profile/bin:/etc/profiles/per-user/claudio/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/claudio/bin:/home/claudio/.local/bin:/home/claudio/go/bin:/home/claudio/.gem/ruby/2.6.0/bin:/home/claudio/.npm-packages/bin:/home/claudio/.jenv/bin:/home/claudio/.githubcli/bin:/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin:/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31/bin:/nix/store/aja0dimyn0sg5b9zf1cav4k43p8h5xqc-findutils-4.7.0/bin:/nix/store/4z79ipgxqn80ns7mpax25zmb77i3ndfw-gawk-5.1.0/bin:/nix/store/xhvk95cjr2dk339airqxqfk04c0zras6-gnugrep-3.4/bin:/nix/store/1yyn6aar4kw3vjn2fs5xv5jxywdly8wn-gnutar-1.32/bin:/nix/store/mgkwf0c30x2xdw98nh7kj40n83wwv9sf-gnused-4.8/bin:/nix/store/ljjm1r3hn8wmlh5gp38vms13hipjmygy-gzip-1.10/bin:/nix/store/zwms4mg5cf5vmzg9wlskl54fck3643z4-which-2.21/bin:/nix/store/bs0d5iz7isfa8spbp2d4w31sbkkbd6ff-unzip-6.0/bin:/nix/store/y6kf7b0bf91if7i11pk84rxszvbggnqk-file-5.39/bin:/nix/store/jcbs5xa84wk053c7mnhhl2998j97vslw-zip-3.0/bin"
...
```
