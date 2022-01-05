From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maigret: 0.3.1 -> 0.4.0
Date: Wed, 05 Jan 2022 18:04:42 +0000
Message-ID: <153320.c1005953955@nixpkgs.nixlore.dev>
In-Reply-To: <153320@nixpkgs.nixlore.dev>
References: <153320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153320#issuecomment-1005953955
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and works properly but it's trying to self update a resources file at every run which can't happen because it's inside the Nix store:
```
$ /nix/store/ff0f344l8mbm094zz6w1g0xbcxhl7qkc-maigret-0.4.0/bin/maigret foobar --tags dating
[-] Starting a search on top 8 sites from the Maigret database...
[!] You can run search by full list of sites with flag `-a`
[*] Checking username foobar on:
100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 8/8 [00:01<00:00,  4.70it/s]
[*] Short text report:
Search by username foobar returned 0 accounts.
Extended info extracted from 0 accounts.
Traceback (most recent call last):
  File "/nix/store/ff0f344l8mbm094zz6w1g0xbcxhl7qkc-maigret-0.4.0/bin/.maigret-wrapped", line 9, in <module>
    sys.exit(run())
  File "/nix/store/ff0f344l8mbm094zz6w1g0xbcxhl7qkc-maigret-0.4.0/lib/python3.9/site-packages/maigret/maigret.py", line 723, in run
    loop.run_until_complete(main())
  File "/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/lib/python3.9/asyncio/base_events.py", line 642, in run_until_complete
    return future.result()
  File "/nix/store/ff0f344l8mbm094zz6w1g0xbcxhl7qkc-maigret-0.4.0/lib/python3.9/site-packages/maigret/maigret.py", line 717, in main
    db.save_to_file(db_file)
  File "/nix/store/ff0f344l8mbm094zz6w1g0xbcxhl7qkc-maigret-0.4.0/lib/python3.9/site-packages/maigret/sites.py", line 304, in save_to_file
    with open(filename, "w") as f:
OSError: [Errno 30] Read-only file system: '/nix/store/ff0f344l8mbm094zz6w1g0xbcxhl7qkc-maigret-0.4.0/lib/python3.9/site-packages/maigret/resources/data.json'
```
@fabaff is there a way to change this behavior?
