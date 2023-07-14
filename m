From: "bradzacher" <bradzacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NodeJS + Linux - IPC via webpack thread-loader is incorrectly received
Date: Fri, 14 Jul 2023 02:04:30 +0000
Message-ID: <243374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243374
X-GitHub-Login: bradzacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This bug is a bit complicated. A few weeks ago I upgraded my company's codebase to NodeJS 18 (bumping to this commit 9c705787cbb1721d4c1c5e46b04beff54a10ecd3). Everything went fine during the upgrade - except we've recently found a very weird crash in a very specific case.

We bundle our large monorepo with [webpack](https://www.npmjs.com/package/webpack) and [thread-loader](https://www.npmjs.com/package/thread-loader). After upgrading to the above commit - the build started to crash out with the following error:
```
<path>/node_modules/thread-loader/dist/readBuffer.js:40
        callback(null, Buffer.concat(buffers, length));
        ^
SyntaxError: Unexpected token  in JSON at position 251504
```
We tried reproducing this bug locally on our laptops and we couldn't.
When we SSH'd into one of the linux CI boxes and ran the same commands - we could reproduce it.
This told us it was something OS-specific.

We symptom the problem deeper and in a nutshell it is as follows:
During a build webpack (via `thread-loader`) spawns two child workers via node's `child_process`. It uses node's builtin message passing streams to communicate via JSON blobs between the processes. Because communication is buffered, `thread-loader` precedes the blob with a 32-bit int dictating the length of the following message - which allows the receiver to know when to keep reading and when to stop.
When serialised as bytes of a utf-8 string - a small enough BE 32-bit integer is lead with 0 bytes (eg `53148` can be hex encoded as `00 00 cf 9c`).
So we figured out that what's happening is that the first message is being interrupted by the next message - so the payload looks like: `<int>{..partial json..<int>{..json..}` - or put another way: `<int>{..partial json..\0\0\xcf\x9c{..json..}`.
Null bytes are disallowed by JSON parsers - leading the JSON parser to crash when it reaches the start of the 2nd integer.

Originally we thought it was an out-of-date package or something weird with our webpack customisations - but after updating packages and cutting back as much as we can - the issue still persisted. We investigated `thread-loader` and found that whilst it is complicated, it doesn't use any native npm packages - just node's APIs.

Next we thought that it might be a breakage specifically in Node18 - so we updated the nix config to Node16 and it still crashed in exactly the same way. I went to try Node14 on the commit but Node14 isn't a cached build. Because I didn't want to sit through the ~3h local build I installed v14 via nvm and ran the build outside nix and it worked. For sanity check I then went to bisect to narrow down which major version broke things and to my surprise the build passed successfully on all node versions outside of nix - I tried 14, 15, 16, 17 and 18 (installed from nvm) and they all worked.

This narrowed the problem space down to it specifically being the nix build of NodeJS on Linux. Next we thought that the nix commit might be a broken build - so we tried updating to a newer commit (fc4810bfca66fc4f3a8f5d4cceb1621e79bc91bb) and it crashed in the same way.

Which further narrowed it down - it must be a dependency of NodeJS within nix that's broken. To validate that it wasn't our overlay that broke something I isolated NodeJS and it was still broken.

I'm currently at a bit of a loss as to what the problem might be. I'm going to try a few old commits  to see if I can get a bisect of sorts - but it's going to take a while given how long NodeJS takes to build.

I was hoping that with my description one of the maintainers or experts might have an idea that points towards a fix.

### Steps To Reproduce

Sadly I don't have an exact reproduction for you - I haven't been able to properly isolate it. AFAICT it needs quite a large codebase (>50k files) running through a webpack build.

I'll see if I can create one whilst I wait for builds to complete.

### Expected behavior
NodeJS + webpack + thread loader works on linux

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@marsam @cko @gilligan @cillianderoiste

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-1028-aws, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs-23.11pre494885.683f2f5ba2e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243374
