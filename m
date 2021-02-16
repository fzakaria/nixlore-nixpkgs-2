From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shebangs of some perl packages have several duplicates
Date: Tue, 16 Feb 2021 19:37:12 +0000
Message-ID: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some Perl packages have `-I` entries that are repeated several times. This breaks the `bin` outputs on macOS, where the shebang must fit within 512 characters or so.

I am submitting PRs to add `shortenPerlShebang` when I hit this problem, but it feels like a bandaid.

**To Reproduce**
See the `PerlTidy` and `DevelNYTProf` outputs before my `shortenPerlShebang` PRs. For instance, the `perltidy` script without using `shortenPerlShebang` starts with (newlines added for readability):
```
#!/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/bin/perl
  -I/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/lib/perl5/site_perl
  -I/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/lib/perl5/site_perl
  -I/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/lib/perl5/site_perl
  -I/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/lib/perl5/site_perl
  -I/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/lib/perl5/site_perl
  -I/nix/store/kphxjbcg6gkybal8a9zxmqwvhhbrnc40-perl5.32.0-Perl-Tidy-20201207/lib/perl5/site_perl
```
**Expected behavior**
The shebang should not have duplicates, for instance `perltidy` can be
```
#!/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/bin/perl
  -I/nix/store/4x1n703dm62d173qz3xzyhqwiwcmgkw2-perl-5.32.0/lib/perl5/site_perl
  -I/nix/store/kphxjbcg6gkybal8a9zxmqwvhhbrnc40-perl5.32.0-Perl-Tidy-20201207/lib/perl5/site_perl
```
**Additional context**
I am not entirely sure this is a `nixpkgs` problem, or a `MakeMaker` problem. I confess I don't understand the build system well enough, and the `shortenPerlShebang` is a reasonable solution at any rate.

**Notify maintainers**

@veprbl might know about this?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels: `"nixpkgs-21.03pre269455.3155a9e966a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113330
