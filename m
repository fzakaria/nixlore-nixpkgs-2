From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: update default version to `ruby_3_1`
Date: Wed, 26 Apr 2023 09:45:25 +0000
Message-ID: <224018.c1523114866@nixpkgs.nixlore.dev>
In-Reply-To: <224018@nixpkgs.nixlore.dev>
References: <224018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224018#issuecomment-1523114866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it's notable that some `*-darwin` packages now started to fail with
```
In file included from /nix/store/l2whshj7myn1lpbwj5sgzgqjavnc3lzs-ruby-3.1.4/include/ruby-3.1.0/ruby.h:38:
In file included from /nix/store/l2whshj7myn1lpbwj5sgzgqjavnc3lzs-ruby-3.1.4/include/ruby-3.1.0/ruby/ruby.h:25:
In file included from /nix/store/l2whshj7myn1lpbwj5sgzgqjavnc3lzs-ruby-3.1.4/include/ruby-3.1.0/ruby/defines.h:73:
In file included from /nix/store/l2whshj7myn1lpbwj5sgzgqjavnc3lzs-ruby-3.1.4/include/ruby-3.1.0/ruby/backward/2/attributes.h:42:
In file included from /nix/store/l2whshj7myn1lpbwj5sgzgqjavnc3lzs-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/attr/pure.h:25:
/nix/store/l2whshj7myn1lpbwj5sgzgqjavnc3lzs-ruby-3.1.4/include/ruby-3.1.0/ruby/assert.h:132:1: error: '__declspec' attributes are not enabled; use '-fdeclspec' or '-fms-extensions' to enable support for __declspec attributes
RBIMPL_ATTR_NORETURN()
^
/nix/store/l2whshj7myn1lpbwj5sgzgqjavnc3lzs-ruby-3.1.4/include/ruby-3.1.0/ruby/internal/attr/noreturn.h:29:33: note: expanded from macro 'RBIMPL_ATTR_NORETURN'
# define RBIMPL_ATTR_NORETURN() __declspec(noreturn)
                                ^
```
(e.g. `notmuch`, `vim-darwin`, etc.)
