From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Fri, 09 Feb 2024 04:08:38 +0000
Message-ID: <150655.c1935304859@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-1935304859
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For everyone running into this: Until this is available in the NixOS clang configuration, I've worked around this in my project by adding the`-xc++` flag in the `.bazelrc` as option to be passed to the compiler.
That way bazel will add the necessary option, and from there, the now invoked `clang -xc++` will find its includes.

So roughly a line like this in the `.bazelrc`
```
build --cxxopt=-xc++ --host_cxxopt=-xc++
```

(relevant PR https://github.com/chipsalliance/verible/pull/2104)
