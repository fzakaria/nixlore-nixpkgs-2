From: "maxbachmann" <maxbachmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.rapidfuzz: fails to build on darwin
Date: Sat, 03 Dec 2022 10:57:58 +0000
Message-ID: <204022.c1336134516@nixpkgs.nixlore.dev>
In-Reply-To: <204022@nixpkgs.nixlore.dev>
References: <204022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204022#issuecomment-1336134516
X-GitHub-Login: maxbachmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that cmake selects an incorrect linker. I am currently unsure what's the reason for this. Following https://github.com/emscripten-core/emscripten/issues/11143 I think I might need to set:
```
set(CMAKE_C_COMPILER_AR "${CMAKE_AR}")
set(CMAKE_CXX_COMPILER_AR "${CMAKE_AR}")
set(CMAKE_C_COMPILER_RANLIB "${CMAKE_RANLIB}")
set(CMAKE_CXX_COMPILER_RANLIB "${CMAKE_RANLIB}")
```

@dotlambda I have zero experience with nix os + no access to a mac. Is there any way to patch `rapidfuzz` in the build system here to check whether this solves the issue?
