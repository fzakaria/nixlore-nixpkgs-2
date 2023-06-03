From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `strip-nondeterminism` fails on darwin: Can't locate Sub/Override.pm
Date: Sat, 03 Jun 2023 12:18:23 +0000
Message-ID: <235757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235757
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running the `strip-nondeterminism` script on a zip archive on darwin (nixos-23.05 and nixos-unstable) fails with:
```
Can't locate Sub/Override.pm in @INC (you may need to install the Sub::Override module) (@INC contains: /nix/store/aywjq0msa7kzccxddin0mivlzqwsnb69-perl-5.36.0/lib/perl5/site_perl/5.36.0/darwin-thread-multi-2level /nix/store/aywjq0msa7kzccxddin0mivlzqwsnb69-perl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/aywjq0msa7kzccxddin0mivlzqwsnb69-perl-5.36.0/lib/perl5/site_perl /nix/store/d2mdh637wwhmzfnrccw1f7nyx7ajl4yx-perl5.36.0-Archive-Zip-1.68/lib/perl5/site_perl/5.36.0/darwin-thread-multi-2level /nix/store/d2mdh637wwhmzfnrccw1f7nyx7ajl4yx-perl5.36.0-Archive-Zip-1.68/lib/perl5/site_perl/5.36.0 /nix/store/d2mdh637wwhmzfnrccw1f7nyx7ajl4yx-perl5.36.0-Archive-Zip-1.68/lib/perl5/site_perl /nix/store/a33pg11ajzjlxwyq1w3b9wr4897haij1-perl5.36.0-Archive-Cpio-0.10/lib/perl5/site_perl/5.36.0/darwin-thread-multi-2level /nix/store/a33pg11ajzjlxwyq1w3b9wr4897haij1-perl5.36.0-Archive-Cpio-0.10/lib/perl5/site_perl/5.36.0 /nix/store/a33pg11ajzjlxwyq1w3b9wr4897haij1-perl5.36.0-Archive-Cpio-0.10/lib/perl5/site_perl /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl/5.36.0/darwin-thread-multi-2level /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl/5.36.0 /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl /nix/store/aywjq0msa7kzccxddin0mivlzqwsnb69-perl-5.36.0/lib/perl5/5.36.0/darwin-thread-multi-2level /nix/store/aywjq0msa7kzccxddin0mivlzqwsnb69-perl-5.36.0/lib/perl5/5.36.0) at /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl/5.36.0/File/StripNondeterminism/handlers/zip.pm line 29.
       > BEGIN failed--compilation aborted at /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl/5.36.0/File/StripNondeterminism/handlers/zip.pm line 29.
       > Compilation failed in require at /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl/5.36.0/File/StripNondeterminism/handlers/jar.pm line 29.
       > BEGIN failed--compilation aborted at /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl/5.36.0/File/StripNondeterminism/handlers/jar.pm line 29.
       > Compilation failed in require at /nix/store/1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl/5.36.0/File/StripNondeterminism.pm line 178.
```

[here](https://github.com/avdv/scalals/actions/runs/5163398829/jobs/9301698351?pr=201)

Looking at the `strip-nondeterminism` script on linux and darwin, the Sub-Override module is just missing from the darwin script:
```
#!/nix/store/aywjq0msa7kzccxddin0mivlzqwsnb69-perl-5.36.0/bin/perl
use lib "/nix/store/aywjq0msa7kzccxddin0mivlzqwsnb69-perl-5.36.0/lib/perl5/site_perl", "/nix/stored2mdh637wwhmzfnrccw1f7nyx7ajl4yx-perl5.36.0-Archive-Zip-1.68/lib/perl5/site_perl", "/nix/storea33pg11ajzjlxwyq1w3b9wr4897haij1-perl5.36.0-Archive-Cpio-0.10/lib/perl5/site_perl", "/nix/store1gybah7kb6bzfl193l1957gv0jwdqbyw-perl5.36.0-strip-nondeterminism-1.13.1/lib/perl5/site_perl";
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p zip --command 'echo test > test; zip test test'`
2. `nix-shell -p strip-nondeterminism --command 'strip-nondeterminism test.zip'`


### Expected behavior
It should be able to process the zip file.

cc: @Artturin @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235757
