From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Wed, 28 Sep 2022 01:00:30 +0000
Message-ID: <173225.c1260259817@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#issuecomment-1260259817
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed working. After
```
nix-build -A yosys-symbiflow
```

Using yosys and directly importing the just generated Surelog systemverilog plugin, using the new `read_systemverilog` command works as expected:

```
$ yosys
# ...
 Yosys 0.20 (git sha1 4fcb95ed087, gcc 11.3.0 -fPIC -Os)

yosys> plugin -i /nix/store/1hcspmyzms91gls830chgm7079k9hxm3-yosys-symbiflow-systemverilog-plugin-2022.09.27/share/yosys/plugins/systemverilog.so

yosys> read_systemverilog "foo.sv"
1. Executing Verilog with UHDM frontend.
[INF:CM0023] Creating log file ./slpp_all/surelog.log.
[WRN:PA0205] foo.sv:1:1: No timescale set for "foo".

[INF:CP0300] Compilation...

[INF:CP0303] foo.sv:1:1: Compile module "work@foo".

[INF:CP0302] Compile class "work@mailbox".

[INF:CP0302] Compile class "work@process".

[INF:CP0302] Compile class "work@semaphore".

[INF:EL0526] Design Elaboration...

[NTE:EL0503] foo.sv:1:1: Top level module "work@foo".

[NTE:EL0508] Nb Top level modules: 1.

[NTE:EL0509] Max instance depth: 1.

[NTE:EL0510] Nb instances: 1.

[NTE:EL0511] Nb leaf instances: 1.

[INF:UH0706] Creating UHDM Model...

[  FATAL] : 0
[ SYNTAX] : 0
[  ERROR] : 0
[WARNING] : 1
[   NOTE] : 5
Generating RTLIL representation for module `\foo'.

yosys>
```
