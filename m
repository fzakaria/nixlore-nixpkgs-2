From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Sun, 30 Jul 2023 12:23:52 +0000
Message-ID: <243448.c1657126390@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1657126390
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the source code, flutter will use the cache correctly if there's a FLUTTER_CACHE_DIR defined, but in this case it won't work, maybe to added a symlink to the flutter-cache-dir from the flutter derivation is better?

Originally, the artifacts were symlinked to the Flutter derivation. However, due to the need to recompile Flutter and depend on Nix store optimizations to save space every time the artifacts changed, it was modified in #240715 to retrieve the cache from an environment variable instead. This change removed the need to rebuild the Flutter derivation.

Perhaps we should patch the 2 `artifacts_dir` variables in podhelper.rb to use the environment variable? Would that work?
```ruby
artifacts_dir = File.join(ENV['FLUTTER_CACHE_DIR'], 'artifacts', 'engine')
```
