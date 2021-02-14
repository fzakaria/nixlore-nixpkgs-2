From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: yabridge/yabridgectl
Date: Sun, 14 Feb 2021 17:58:36 +0000
Message-ID: <108791.c778814687@nixpkgs.nixlore.dev>
In-Reply-To: <108791@nixpkgs.nixlore.dev>
References: <108791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108791#issuecomment-778814687
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alpmestan I'm able to sync them with yabridgectl, but they fail to load in Reaper. I'm using `wineWowPackages.minimal` (currently version 6.0) to build yabridge, but I have a custom build of wine staging 6.0 currently installed.

@robbert-vdh `yabridge-host.exe` seems to be working fine:
```
> /nix/store/fyahkj0qsg1prd8ihj6lrb0xsshp3q47-yabridge-3.0.0/bin/yabridge-host.exe
002c:fixme:winediag:LdrInitializeThunk wine-staging 6.0 is a testing version containing experimental patches.
002c:fixme:winediag:LdrInitializeThunk Please mention your exact version when filing bug reports on winehq.org.
0050:err:ole:start_rpcss Failed to start RpcSs service
Usage: yabridge-host.exe <plugin_type> <plugin_location> <endpoint_base_directory>
```
```
> /nix/store/fyahkj0qsg1prd8ihj6lrb0xsshp3q47-yabridge-3.0.0/bin/yabridge-host.exe foo bar baz
002c:fixme:winediag:LdrInitializeThunk wine-staging 6.0 is a testing version containing experimental patches.
002c:fixme:winediag:LdrInitializeThunk Please mention your exact version when filing bug reports on winehq.org.
0060:err:ole:start_rpcss Failed to start RpcSs service
Initializing yabridge host version 3.0.0
Preparing to load <unknown> plugin at 'bar'
Unknown plugin type 'foo'
```
