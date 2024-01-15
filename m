From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.msgpack: drop nonexistent dependency on msgpack
Date: Mon, 15 Jan 2024 05:20:59 +0000
Message-ID: <239168.c1891319961@nixpkgs.nixlore.dev>
In-Reply-To: <239168@nixpkgs.nixlore.dev>
References: <239168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239168#issuecomment-1891319961
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ diffoscope /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2 /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2
--- /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2
+++ /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2
│   --- /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/nix-support
├── +++ /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/nix-support
│ │   --- /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/nix-support/gem-meta
│ ├── +++ /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/nix-support/gem-meta
│ │ │   --- /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/nix-support/gem-meta/install-path
│ │ ├── +++ /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/nix-support/gem-meta/install-path
│ │ │ @@ -1 +1 @@
│ │ │ -/nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/gems/msgpack-1.7.2
│ │ │ +/nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/gems/msgpack-1.7.2
│ │ │   --- /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/nix-support/gem-meta/require-paths
│ │ ├── +++ /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/nix-support/gem-meta/require-paths
│ │ │ @@ -1 +1 @@
│ │ │ -/nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/msgpack-1.7.2 lib
│ │ │ +/nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/msgpack-1.7.2 lib
│ │   --- /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/nix-support/setup-hook
│ ├── +++ /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/nix-support/setup-hook
│ │ @@ -1,3 +1,3 @@
│ │ +addToSearchPath GEM_PATH /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0
│ │ +addToSearchPath RUBYLIB /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/gems/msgpack-1.7.2//nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/msgpack-1.7.2
│ │ +addToSearchPath RUBYLIB /nix/store/79ds50h0ziwlcy3szmkjl1m0azr8wkqw-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/gems/msgpack-1.7.2/lib
│ │ -addToSearchPath GEM_PATH /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0
│ │ -addToSearchPath RUBYLIB /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/gems/msgpack-1.7.2//nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/msgpack-1.7.2
│ │ -addToSearchPath RUBYLIB /nix/store/y02siyvgx1gmajywj7nd253l5xdcp533-ruby3.1.4-msgpack-1.7.2/lib/ruby/gems/3.1.0/gems/msgpack-1.7.2/lib
```
