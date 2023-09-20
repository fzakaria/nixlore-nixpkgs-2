From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang -std=c++11 does not find C++ headers
Date: Wed, 20 Sep 2023 21:20:43 +0000
Message-ID: <256360.c1728442852@nixpkgs.nixlore.dev>
In-Reply-To: <256360@nixpkgs.nixlore.dev>
References: <256360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256360#issuecomment-1728442852
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by adding the following line to my `.bazelrc`:

```conf
build --cxxopt=-xc++ --host_cxxopt=-xc++
```

Not sure why this is required by the flavour of `clang` shipped with Bazel, maybe some version incompatibility since Nix still gives me version 11, while the one on the host OS is version 16.

Anyway, since I'm not sure whether this is a bug or working as intended, I'll keep it open, but since my problem is now solved, feel free to close this if this is expected behaviour.
