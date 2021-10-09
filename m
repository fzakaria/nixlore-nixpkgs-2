From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perl-modules: set PERL_HASH_SEED=0
Date: Sat, 09 Oct 2021 08:57:05 +0000
Message-ID: <141083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141083
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed non-determinism in perl534Packages.libnet:

  -perl5.34.0-libnet-3.12/lib/perl5/site_perl/5.34.0/Net/libnet.cfg
  +perl5.34.0-libnet-3.12.check/lib/perl5/site_perl/5.34.0/Net/libnet.cfg
   Ordering differences only
   {
  -   'ph_hosts' => [],
      'daytime_hosts' => [],
  +   'ph_hosts' => [],
  ...

It's caused by a raw dump of perl's dictionaries governed
by PERL_HASH_SEED=0. Let's stabilize it's output with and
while at it stabilize execution during build as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141083
base-commit: 8077f060f341ffebfa412dbbe337cafbc0ff8254
