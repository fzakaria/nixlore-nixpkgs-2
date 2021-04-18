From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package php-with-extensions-7.3.25 be without phpize,and no php-dev package
Date: Sun, 18 Apr 2021 16:18:27 +0000
Message-ID: <110826.c822017823@nixpkgs.nixlore.dev>
In-Reply-To: <110826@nixpkgs.nixlore.dev>
References: <110826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110826#issuecomment-822017823
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running into this issue, but I need an environment where `php-config` points to a `php` binary that has an additional extension, `tokenizer` built in.
> 
> I understand why this line doesn't work, but my latest attempt at this:
> 
> ```nix
> (pkgs.php80.unwrapped.dev.withExtensions ({all, ...}: with all; [tokenizer]))
> ```
> 
> Doesn't work because `phpWithExtensions`'s `symlinkJoin`'s `paths` is only passed in `php` & not `php.dev`, right?
> 
> I think a simple fix would be to add it, but that would bloat the `php` packages and basically undo putting development stuff in `php.dev`. What's the solution?
> 
> Ideally `symlinkJoin` could work with multiple outputs, but that seems like a bigger ask & has additional complications
> 
> BTW this is all happening because my extension is using `gen_stub.php` during compile-time

hi bro,it may be more complicated to use in this way.
this is how I deal with it when I'm developing and need some extensions.
use my config `https://github.com/jcleng/nix-dev-jcleng-php72-darwin` (or  php71 branch), and `nix-build` to build myself phpversion,and myself extensions, and useing `ln` uesed. maybe nix doesn't recommended， but its convenient and fast for dev， right
