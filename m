From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Luarocks pyupdater followup
Date: Thu, 12 Aug 2021 21:48:27 +0000
Message-ID: <133296.c897989975@nixpkgs.nixlore.dev>
In-Reply-To: <133296@nixpkgs.nixlore.dev>
References: <133296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133296#issuecomment-897989975
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the script for me:
```
❯ ./maintainers/scripts/update-luarocks-packages 
Traceback (most recent call last):
  File "/home/bemeurer/src/nixpkgs/./maintainers/scripts/update-luarocks-packages", line 193, in <module>
    main()
  File "/home/bemeurer/src/nixpkgs/./maintainers/scripts/update-luarocks-packages", line 188, in main
    update_plugins(editor, args)
  File "/home/bemeurer/src/nixpkgs/maintainers/scripts/pluginupdate.py", line 553, in update_plugins
    update = editor.get_update(args.input_file, args.outfile, args.proc)
  File "/home/bemeurer/src/nixpkgs/./maintainers/scripts/update-luarocks-packages", line 113, in get_update
    cache: Cache = Cache(self.cache_file)
TypeError: __init__() missing 1 required positional argument: 'cache_file_name'
```
If I revert this change it works again (`git revert -m 1 4de33380ef1`)
