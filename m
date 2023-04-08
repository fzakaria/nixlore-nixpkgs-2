From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ModuleBuild and .FileBaseDir: fix cross-compilation WIP
Date: Sat, 08 Apr 2023 18:09:34 +0000
Message-ID: <222427.c1500947229@nixpkgs.nixlore.dev>
In-Reply-To: <222427@nixpkgs.nixlore.dev>
References: <222427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222427#issuecomment-1500947229
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, shit:
```
➜ find /nix/store/l5dn2khpgsf74ai5kjr0qmc3xwdx3n8f-perl5.36.0-Module-Build-0.4231-aarch64-unknown-linux-gnu      
[...]
/nix/store/l5dn2khpgsf74ai5kjr0qmc3xwdx3n8f-perl5.36.0-Module-Build-0.4231-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/Module/Build/PodParser.pm
/nix/store/l5dn2khpgsf74ai5kjr0qmc3xwdx3n8f-perl5.36.0-Module-Build-0.4231-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi
/nix/store/l5dn2khpgsf74ai5kjr0qmc3xwdx3n8f-perl5.36.0-Module-Build-0.4231-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi/auto
/nix/store/l5dn2khpgsf74ai5kjr0qmc3xwdx3n8f-perl5.36.0-Module-Build-0.4231-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi/auto/Module
/nix/store/l5dn2khpgsf74ai5kjr0qmc3xwdx3n8f-perl5.36.0-Module-Build-0.4231-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi/auto/Module/Build
/nix/store/l5dn2khpgsf74ai5kjr0qmc3xwdx3n8f-perl5.36.0-Module-Build-0.4231-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi/auto/Module/Build/.packlist
```
In this case, there are no binaries in there and the result probably runs on aarch64 (I'll test), but this approach will totally break for things that build perl modules.

Edit: the "cross-compiled" File::BaseDir (non-native) perl module successfully loads on aarch64.
