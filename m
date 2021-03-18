From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake generates incorrect compilation database with missing include path.
Date: Thu, 18 Mar 2021 18:25:53 +0000
Message-ID: <104622.c802184922@nixpkgs.nixlore.dev>
In-Reply-To: <104622@nixpkgs.nixlore.dev>
References: <104622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104622#issuecomment-802184922
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, cmake is also biting us.

cmake probes the compiler and populates a list of include paths (and library paths) that the compiler knows about. Because the nixpkgs gcc wrapper feeds `-isystem dir` flags to the unwrapped gcc, for every dir in buildInputs, cmake knows the compiler will always find those paths and will _not_ pass those dirs to the compiler at build time.

Ref. https://stackoverflow.com/a/58589570 and direct link to cmake bug: https://gitlab.kitware.com/cmake/cmake/-/issues/17966.

From the above link(s), it seems this is an alternative workaround for the cmake side:

```
unset(CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES)
unset(CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES)
```

I wonder if there is a way for us to use something else than `-isystem dir`, something with "lower priority" so that cmake doesn't put those include paths on its ignore list (e.g. `CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES`). `CPATH` maybe?
