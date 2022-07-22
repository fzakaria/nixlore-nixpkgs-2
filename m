From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zig build run` fails on auto-generated starter code
Date: Fri, 22 Jul 2022 03:21:28 +0000
Message-ID: <182416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182416
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
$ mkdir -p foo
$ cd foo
$ nix-shell -p zig -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/b7a15e40c871c3ea3293dcb404140d2ac8beebf9.tar.gz # origin/release-22.05, also tried master
$ zig init-exe
$ zig build run
```

The output is

```
thread 205945 panic: index out of bounds
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/zig/system/NativeTargetInfo.zig:662:78: 0x2b27b4 in std.zig.system.NativeTargetInfo.abiAndDynamicLinkerFromFile (build)
                const rpath_list = mem.sliceTo(std.meta.assumeSentinel(strtab[rpoff_usize..].ptr, 0), 0);
                                                                             ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/zig/system/NativeTargetInfo.zig:387:39: 0x2a1436 in std.zig.system.NativeTargetInfo.detectAbiAndDynamicLinker (build)
    return abiAndDynamicLinkerFromFile(env_file, cpu, os, ld_info_list, cross_target) catch |err| switch (err) {
                                      ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/zig/system/NativeTargetInfo.zig:201:47: 0x29cbc2 in std.zig.system.NativeTargetInfo.detect (build)
    var result = try detectAbiAndDynamicLinker(allocator, cpu, os, cross_target);
                                              ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/build.zig:166:49: 0x29747e in std.build.Builder.create (build)
        const host = try NativeTargetInfo.detect(allocator, .{});
                                                ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/special/build_runner.zig:43:39: 0x28d3df in main (build)
    const builder = try Builder.create(
                                      ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/start.zig:561:37: 0x28677a in std.start.callMain (build)
            const result = root.main() catch |err| {
                                    ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/start.zig:495:12: 0x26738e in std.start.callMainWithArgs (build)
    return @call(.{ .modifier = .always_inline }, callMain, .{});
           ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/start.zig:409:17: 0x266426 in std.start.posixCallMainAndExit (build)
    std.os.exit(@call(.{ .modifier = .always_inline }, callMainWithArgs, .{ argc, argv, envp }));
                ^
/nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/lib/zig/std/start.zig:322:5: 0x266232 in std.start._start (build)
    @call(.{ .modifier = .never_inline }, posixCallMainAndExit, .{});
    ^
error: the following build command crashed:
/home/brian/Projects/foo/zig-cache/o/6e482195ad808035b51187beaa4d5146/build /nix/store/k6rllzaacn09chq9cshkkwdr269igqxz-zig-0.9.1/bin/zig /home/brian/Projects/foo /home/brian/Projects/foo/zig-cache /home/brian/.cache/zig run
```

From some quick searching, people on other distros who've encountered something like this have been advised to delete `~/.cache/zig`. That doesn't seem to help here, unfortunately.

I tried making a meaningless change to one zig-dependent package in Nixpkgs, but that package still built fine with `nix-build -A clipbuzz`.

I'm obviously not knowledgeable about Zig at all, so I'm not sure if this is a serious issue.

### Notify maintainers
@aiotter @andrewrk @AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12, NixOS, 22.11 (Raccoon), 22.11.20220721.a174de1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182416
