From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.getLib for OpenSSL libraries
Date: Thu, 31 Mar 2022 11:31:33 +0000
Message-ID: <166430.c1084460010@nixpkgs.nixlore.dev>
In-Reply-To: <166430@nixpkgs.nixlore.dev>
References: <166430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166430#issuecomment-1084460010
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, this does not change OpenSSL itself, right? Does `getLib` return a different path than `out` alrerady? (trying to understand the rebuild set)

Currently, `lib.getLib openssl == openssl.out`.  As I explained in my commit message:

>  The few rebuilds that are introduced come from when I've changed a package builder not to use variable names like openssl.out in scripts / substitution patterns, which would be confusing since they don't hardcode the output any more.

You'll see things where I changed substitution variables from e.g. `openssl.out` to `openssl-lib`, introducing rebuilds, because the alternative would have been leaving a confusing name.
