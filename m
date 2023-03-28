From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Tue, 28 Mar 2023 15:32:10 +0000
Message-ID: <223117.c1487128643@nixpkgs.nixlore.dev>
In-Reply-To: <223117@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#issuecomment-1487128643
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a missing dependency:

```
> auto-patchelf: 1 dependencies could not be 
> error: auto-patchelf could not satisfy dependency libjsoncpp.so.25 wanted by /nix/store/llvi5dmzkcj4wls4fi3k8grvp9rgnw29-fluffychat/lib/libflutter_secure_storage_linux_plugin.so
> auto-patchelf failed to find all the required dependencies.
> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
> /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 79: pop_var_context: head of shell_variables not a function context
> /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1456: pop_var_context: head of shell_variables not a function context
> /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
```
