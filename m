From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 23.3.2 -> 23.3.4
Date: Tue, 11 May 2021 09:39:12 +0000
Message-ID: <122536.c838165437@nixpkgs.nixlore.dev>
In-Reply-To: <122536@nixpkgs.nixlore.dev>
References: <122536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122536#issuecomment-838165437
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Execution of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 122536"` produced:
```
21 packages built:
cl ejabberd elixir elixir_1_10 elixir_1_7 elixir_1_8 elixir_1_9 elixir_ls erlang erlang_javac erlang_nox erlang_odbc erlang_odbc_javac mercury notmuch-bower rabbitmq-server rebar rebar3 relxExe tsung wings
```
and no failures.

After running `iex` (which should launch an interactive Elixir shell, right?) I am getting this though:
```
[nix-shell:~/.cache/nixpkgs-review/pr-122536]$ iex
Erlang/OTP 23 [erts-11.2.2] [source] [64-bit] [smp:12:12] [ds:12:12:10] [async-threads:1] [hipe]

--erl : Unknown option
-user Elixir.IEx.CLI : Unknown option
```
I have no idea if this is a behaviour change due to this PR or not. I do not see this behavior on my current nixpkgs:
```
$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"21.03.git.2247d824fe0"

$ nix-shell -p elixir --run iex
Erlang/OTP 22 [erts-10.7] [source] [64-bit] [smp:12:12] [ds:12:12:10] [async-threads:1] [hipe]

Interactive Elixir (1.11.2) - press Ctrl+C to exit (type h() ENTER for help)
iex(1)>
```
