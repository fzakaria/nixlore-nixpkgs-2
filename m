From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tracy: fix build on macos (fixes #223469)
Date: Fri, 31 Mar 2023 06:56:44 +0000
Message-ID: <223835.c1491405955@nixpkgs.nixlore.dev>
In-Reply-To: <223835@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835#issuecomment-1491405955
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-darwin` build fails, with

```
ld: framework not found UniformTypeIdentifiers
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

You might need to remove `-framework UniformTypeIdentifiers` somewhere in the code, conditionally.
