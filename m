From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldb: fix python lldb library
Date: Wed, 09 Jun 2021 09:47:02 +0000
Message-ID: <126091.c857552528@nixpkgs.nixlore.dev>
In-Reply-To: <126091@nixpkgs.nixlore.dev>
References: <126091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126091#issuecomment-857552528
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kind of works than: 

```
╭─[~/.cache/nixpkgs-review/pr-126091-1]─s1691654@lairg
╰─ ╰─ % export PYTHONPATH=/nix/store/lbqzyhwdp09vicl8dyj170bi48w01s2r-lldb-11.1.0/lib/python3.8/site-packages/
╭─[~/.cache/nixpkgs-review/pr-126091-1]─s1691654@lairg
╰─ ╰─ % /nix/store/lbqzyhwdp09vicl8dyj170bi48w01s2r-lldb-11.1.0/bin/lldb
(lldb) script
Python Interactive Interpreter. To exit, type 'quit()', 'exit()' or Ctrl-D.
>>>
```

This is what sys.prefix looks like:

```
>>> sys.path
['/nix/store/597kkxgc8xzfh0vxmlvdqg93wj9jvwjc-lldb-11.1.0-lib/lib', '/nix/store/597kkxgc8xzfh0vxmlvdqg93wj9jvwjc-lldb-11.1.0-lib/lib/python3.8/site-packages', '/nix/store/lbqzyhwdp09vicl8dyj170bi48w01s2r-lldb-11.1.0/lib/python3.8/site-packages', '/nix/store/h53s9qb9qw1w6jz7w0xayy9f4824bjpk-python3-3.8.9-env/lib/python38.zip', '/nix/store/h53s9qb9qw1w6jz7w0xayy9f4824bjpk-python3-3.8.9-env/lib/python3.8', '/nix/store/h53s9qb9qw1w6jz7w0xayy9f4824bjpk-python3-3.8.9-env/lib/python3.8/lib-dynload', '/nix/store/h53s9qb9qw1w6jz7w0xayy9f4824bjpk-python3-3.8.9-env/lib/python3.8/site-packages', '.']
```

I think a symlink in the right directory like in `./lib` would help with importing it without having to set a PYTHONPATH.
