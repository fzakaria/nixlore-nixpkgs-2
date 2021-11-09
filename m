From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: give elixir services an easy way to get an iex shell (for debugging)
Date: Tue, 09 Nov 2021 13:03:16 +0000
Message-ID: <143844.c964131305@nixpkgs.nixlore.dev>
In-Reply-To: <143844@nixpkgs.nixlore.dev>
References: <143844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143844#issuecomment-964131305
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cookie is definitely a requirement.
Even with the cookie though, I get this cryptic error trying to connect
```
[yt@hetzner-AX41-UEFI-ZFS-NVME:~]$ HOME=/home/yt RELEASE_COOKIE=something_blue RELEASE_TMP=/var/lib/plausible/tmp plausible remote
Erlang/OTP 24 [erts-12.1.4] [source] [64-bit] [smp:12:12] [ds:12:12:10] [async-threads:1] [jit]

Interactive Elixir (1.12.3) - press Ctrl+C to exit (type h() ENTER for help)
*** ERROR: Shell process terminated! (^G to start new job) ***

12:56:13.301 [error] Process #PID<9661.2825.0> on node :"plausible@hetzner-AX41-UEFI-ZFS-NVME" raised an exception
** (ArgumentError) errors were found at the given arguments:

  * 2nd argument: not a pid

    :erlang.monitor(:process, {:error, {%RuntimeError{message: "could not find the user home, please set the HOME environment variable"}, [{System, :user_home!, 0, [file: 'lib/system.ex', line: 349]}, {Path, :resolve_home, 1, [file: 'lib/path.ex', line: 689]}, {Path, :expand, 1, [file: 'lib/path.ex', line: 161]}, {Enum, :"-map/2-lists^map/1-0-", 2, [file: 'lib/enum.ex', line: 1582]}, {Enum, :"-map/2-lists^map/1-0-", 2, [file: 'lib/enum.ex', line: 1582]}, {IEx.Evaluator, :load_dot_iex, 2, [file: 'lib/iex/evaluator.ex', line:227]}, {IEx.Evaluator, :init, 4, [file: 'lib/iex/evaluator.ex', line: 28]}, {:proc_lib, :init_p_do_apply,3, [file: 'proc_lib.erl', line: 226]}]}})
    lib/iex/server.ex:85: IEx.Server.run_without_registration/1

BREAK: (a)bort (A)bort with dump (c)ontinue (p)roc info (i)nfo
```
I've set the home in the starting command, but it doesn't seem to solve the problem.
I've just tried this with plausible which has dynamic user set to true. Not sure really what the problem is. It seems to struggle to find a `.iex` file.
If anybody has an idea, I'm happy to test.
