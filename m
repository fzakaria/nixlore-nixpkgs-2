From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 01 Oct 2021 13:53:55 +0000
Message-ID: <124556.c932249807@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-932249807
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### In terms of memory leak risks

As long as the wrapper is executed as its own process, the OS will take care of freeing any remaining memory when the process exits. So if there are memory leaks in the wrapper, it will simply add an additional constant overhead to the process that has been wrapped while it is running.

It is not possible to free things like the `argv` that was passed to main, even if the child process does not use it - so some constant memory overhead from wrapping seems unavoidable.

We can only safely free memory that is not used by the wrapped program. That essentially means only "temporary" variables can be freed. From the code I've written so far, the only temporary variable that is not consumed by the wrapped process is the result of `char *concat3(char *x, char *y, char *z);`.

The reason `val` can be freed after calling `setenv(key, val, 1);` is that setenv creates its own internal copy of `val`. Since we are not allowed to free environment variables passed from the parent process, we must make sure to only free `val` if it is the result of `char *concat3(char *x, char *y, char *z);`

In contrast to setenv, putenv does not create its own internal copy - which might mean it has slightly less memory overhead. This is why I've used `putenv("key=value")` instead of `setenv(key, value, 1)` in the `setEnv() {}`-bash function.
