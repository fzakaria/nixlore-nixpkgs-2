From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graalvm-ce: 20.3.0 -> 21.0.0
Date: Sun, 07 Feb 2021 17:16:17 +0000
Message-ID: <112042.c774711845@nixpkgs.nixlore.dev>
In-Reply-To: <112042@nixpkgs.nixlore.dev>
References: <112042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112042#issuecomment-774711845
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `irb` on Linux not working.
>
> ```
> $ ./graalvm11-ce/bin/irb
> <internal:core> core/kernel.rb:234:in `gem_original_require': libtruffleruby.so: cannot open shared object file: No such file or directory (RuntimeError)
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/mri/rubygems/core_ext/kernel_require.rb:92:in `require'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/mri/ripper/core.rb:12:in `<top (required)>'
>         from <internal:core> core/kernel.rb:234:in `gem_original_require'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/mri/rubygems/core_ext/kernel_require.rb:92:in `require'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/mri/ripper.rb:2:in `<top (required)>'
>         from <internal:core> core/kernel.rb:234:in `gem_original_require'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/mri/rubygems/core_ext/kernel_require.rb:92:in `require'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/mri/irb.rb:12:in `<top (required)>'
>         from <internal:core> core/kernel.rb:234:in `gem_original_require'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/mri/rubygems/core_ext/kernel_require.rb:92:in `require'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/lib/gems/gems/irb-1.2.6/exe/irb:9:in `<top (required)>'
>         from <internal:core> core/kernel.rb:400:in `load'
>         from <internal:core> core/kernel.rb:400:in `load'
>         from /nix/store/z9c6fpm77sf5i742x2wxdczaynr16n2f-graalvm11-ce-21.0.0/languages/ruby/bin/irb:42:in `<main>'
> ```
Fixed. Also enabled an irb test for Linux so we can make sure it keeps working in the future.
