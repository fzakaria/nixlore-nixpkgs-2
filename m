From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with Markdown.pl (perlPackage.TextMarkdown)
Date: Thu, 21 Apr 2022 22:19:30 +0000
Message-ID: <169602.c1105817808@nixpkgs.nixlore.dev>
In-Reply-To: <169602@nixpkgs.nixlore.dev>
References: <169602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169602#issuecomment-1105817808
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the issues posted, I decided to use the `shortenPerlShebang` to see if it solves the issue.

It seems it does resolve the long shebang issue, but now the script is not able to recognize the `Text::Markdown` module (which is part of the package):

```
> ./result/bin/Markdown.pl
Can't locate Text/Markdown.pm in @INC (you may need to install the Text::Markdown module) (@INC contains: /nix/store/xvacdngzsxn6hwnymncs8iv752aal4j0-perl-5.34.1/lib/perl5/site_perl /nix/store/l71nrkaw7w7na5k8fryg9mr09x01qviz-perl5.34.1-List-MoreUtils-0.430/lib/perl5/site_perl /nix/store/kipv5cf0ymlbydyq0li7q723isa6hmn4-perl5.34.1-Exporter-Tiny-1.002002/lib/perl5/site_perl /nix/store/gjkhvsslpjbm27hsm7nm5zi18m2g2a17-perl5.34.1-List-MoreUtils-XS-0.430/lib/perl5/site_perl /nix/store/k5728cqvn2cnm9wnhm0n7gr78iw3rk8w-perl5.34.1-Test-Differences-0.67/lib/perl5/site_perl /nix/store/sqpa8rzxfy52xb4dnm63icwfff2y5skd-perl5.34.1-Capture-Tiny-0.48/lib/perl5/site_perl /nix/store/32f5rgflgkq764nqhpka7lb0467ya1j0-perl5.34.1-Text-Diff-1.45/lib/perl5/site_perl /nix/store/ahwg0d7516lfnnn1ysr2sv7amiyspxs1-perl5.34.1-Algorithm-Diff-1.1903/lib/perl5/site_perl /nix/store/0icv9jkan4vwc1ycf3r9xmqxljxnhlwx-perl5.34.1-Test-Exception-0.43/lib/perl5/site_perl /nix/store/mmx4k204cbzj838bhxiaci9l1i2lvsr7-perl5.34.1-Sub-Uplevel-0.2800/lib/perl5/site_perl /nix/store/siad2md0i0pbqf80pszz93gikr9py3fb-perl5.34.1-Text-Markdown-1.000031/lib/perl5/site_perl /nix/store/fx7cw88j9cqgx9gkmaspwpibicdw349m-perl-5.34.0/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi /nix/store/fx7cw88j9cqgx9gkmaspwpibicdw349m-perl-5.34.0/lib/perl5/site_perl/5.34.0 /nix/store/fx7cw88j9cqgx9gkmaspwpibicdw349m-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi /nix/store/fx7cw88j9cqgx9gkmaspwpibicdw349m-perl-5.34.0/lib/perl5/5.34.0) at ./result/bin/Markdown.pl line 5.
BEGIN failed--compilation aborted at ./result/bin/Markdown.pl line 5.
```

And you can see that on the `@INC` list there is `/nix/store/siad2md0i0pbqf80pszz93gikr9py3fb-perl5.34.1-Text-Markdown-1.000031/lib/perl5/site`, that contains `Text/Markdown.pm`.

At least, if I run the following nix-shell `nix-shell -I nixpkgs=. -p 'perl.withPackages(p:[p.TextMarkdown])'` (idea I got based on this [Discourse thread](https://discourse.nixos.org/t/solved-perl-include-path/14158)), it works successfully.

So I'm not sure if the `bin/Markdown.pl` script requires some kind of extra patching
