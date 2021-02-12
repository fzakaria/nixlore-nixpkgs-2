From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Fri, 12 Feb 2021 13:43:09 +0000
Message-ID: <107933.c778202678@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-778202678
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW when I try to build this, it tries to write rdoc files into /homeless-shelter:

```
builder for '/nix/store/sv7qgkyww7wmdg9vppga3n8phic7ki46-ruby-3.0.0.drv' failed with exit code 2; last 10 log lines:
   Could not be configured. It will not be installed.
     Check ext/win32ole/mkmf.log for more details.
  *** Fix the problems, then remove these directories and try again if you want.
  make[1]: Leaving directory '/private/tmp/nix-build-ruby-3.0.0.drv-0/source'
  Generating RDoc documentation
  uh-oh! RDoc had a problem:
  Operation not permitted @ dir_s_mkdir - /homeless-shelter

  run with --debug for full backtrace
  make: *** [uncommon.mk:567: rdoc] Error 1
cannot build derivation '/nix/store/wjcyhvjzkw08vik0lfrk7da648jis3ky-env.drv': 1 dependencies couldn't be built
```

I'm using nix on macOS 10.15.7. I checked out nixpkgs, merged @marsam's branch into master and applied @manveru's patch, then ran `nix-shell -p nixpkgs-review --run "nixpkgs-review rev --package ruby_3_0 HEAD"`

[Here's the build log](https://github.com/NixOS/nixpkgs/files/5972184/ruby3.log), in case it's any help

If instead I build 2.7 (`nix-shell -p nixpkgs-review --run "nixpkgs-review rev --package ruby_2_7 HEAD"`), it seems fine - no complaints about trying to write rdoc files to homeless-shelter, at leat.

Update: Ah, if I set `docSupport=false`, then 3.0 does built ok. I'm going to try running our ruby app against it & see if anything explodes.
