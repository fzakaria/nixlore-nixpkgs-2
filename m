From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: fix also .so names in darwin
Date: Wed, 12 Apr 2023 00:21:21 +0000
Message-ID: <202575.c1504321111@nixpkgs.nixlore.dev>
In-Reply-To: <202575@nixpkgs.nixlore.dev>
References: <202575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202575#issuecomment-1504321111
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs to be moved to `staging` @Cloudef , but it sounds like a good idea to me. On my current darwin system:
```
➜  ~ find /nix/store -type f -name '*.dylib' | wc -l
4685
➜  ~ find /nix/store -type f -name '*.so' | wc -l
2870
```
So yes, there's lots of those and `ack 'install_name_tool.*so' pkgs` does bring up a few hits where the fixes are done explicitly. (There's likely also a few wrappers masking the issue, but they're not as easy to grep for)
