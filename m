From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Fri, 13 Oct 2023 12:40:41 +0000
Message-ID: <216655.c1761453139@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1761453139
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also went back and fixed the stdenv being provided to `llvmPackages_rocm.rocmClangStdenv`. And I set the env directly through

```
  HIP_PATH="${hip}/hip"
```

instead of the shell hook. Now it finds `hip_add_library`for now. So I'll be doing a little bit of investigating before continuing.
I wasn't aware of setting the PATH directly. My bad.
