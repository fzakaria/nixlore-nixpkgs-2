From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] perlPackages: bulk update
Date: Sat, 13 Feb 2021 19:55:25 +0000
Message-ID: <112386.c778669681@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386#issuecomment-778669681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `NetServerSSPrefork`, `NetZooKeeper`, `Tirex` are candidates to move to external files as other non-CPAN modules
2. bug: `ExtUtilsCBuilder` depends on `config.allowAliases`
```
{
....
  ExtUtilsCBuilder = buildPerlPackage {
....
 
} // lib.optionalAttrs (config.allowAliases or true) {
  ExtUtilsCBuilder = null; # part of Perl 5.28
}
```
