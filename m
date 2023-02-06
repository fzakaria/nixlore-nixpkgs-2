From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Verible: compile on Linux and Darwin.
Date: Mon, 06 Feb 2023 00:50:17 +0000
Message-ID: <214797.c1418331144@nixpkgs.nixlore.dev>
In-Reply-To: <214797@nixpkgs.nixlore.dev>
References: <214797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214797#issuecomment-1418331144
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround to tell the compiler that we compile c++ here seems to get things a bit further but ultimately still fail.

C++ files compile (headers are found this time), but then the resulting binaries fail to execute with the following error:

```
dyld[72484]: missing symbol called
```

  * aarch64: https://logs.nix.ci/?key=nixos/nixpkgs.214797&attempt_id=d13e8e63-b9a8-4cea-8749-9d3fb9d771b8
  * x86: https://logs.nix.ci/?key=nixos/nixpkgs.214797&attempt_id=d0851189-f213-4c4c-b12f-cf50a49227e8
 
Probably someone knowing how the compiler-set-up on Darwin is can help here. From what I gather, this is dynamically linked binaries not working.
