From: "fangjunzhou" <fangjunzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Fri, 17 Jan 2025 22:31:24 +0000
Message-ID: <252838.c2599318309@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2599318309
X-GitHub-Login: fangjunzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still got `unable to locate debugserver`

```bash
$ env | grep -i lldb                                                       
$ nix run nixpkgs#lldb -- -o 'break set --name main' -o 'run' build/drawsvg
(lldb) target create "build/drawsvg"
Current executable set to '/Users/fangjun/Documents/stanford/cs248a/cs248a-draw-svg/build/drawsvg' (arm64).
(lldb) break set --name main
Breakpoint 1: 53 locations.
(lldb) run
error: unable to locate debugserver
(lldb) q
```

@n8henrie Which version of MacOS are you using? I suspect it's related to the new system. I saw some posts online saying you are suppose to use `debugserver` instead of `lldb-server` on Darwin system. But lldb on nix only ship with `lldb-server`. Maybe `lldb-server` stopped working on the new system? Not sure if that's related.

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/fangjun/.nix-defexpr/channels/nixpkgs`
```
