From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cc <file> -o /dev/null` fails on aarch64-darwin
Date: Sun, 09 Jan 2022 23:18:45 +0000
Message-ID: <154203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154203
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed [OfBorg failing to build](https://github.com/NixOS/nixpkgs/pull/154190/checks?check_run_id=4755232149) oil-dev on aarch64-darwin.

It's failing on a [~sanity-check](https://github.com/oilshell/oil/blob/8fbc09bb3254cee944b0450f640e268c2f627bec/configure#L158-L160) Oil's `configure` script is performing. I think I've successfully boiled the failing check down to a nix-shell oneliner that works on x86_64-darwin but fails on aarch64-darwin as below:
```console
$ nix-shell -p stdenv --command 'cc -o /dev/null -x c <(echo "int main(void){ return 0; }"); echo $?'
libc++abi: terminating with uncaught exception of type SigTool::NotAMachOFileException: std::exception
/nix/store/r2pg5y3iyvsdx996iqynm4b414blbwpc-post-link-sign-hook: line 2: 95193 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/pil07xvm57xbiczfqqj0cmrycwimapr5-sigtool-0.1.2/bin/codesign -f -s - "$linkerOutput"
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
134
```
I'm not really familiar with anything at this level, but dropping `-o /dev/null` causes the invocation to work, and it seems plausible that the post-link-sign-hook trying to codesign /dev/null could cause trouble.

I don't know what the appropriate fix is, but I see where `/dev/null` would get picked up and set to `$linkerOutput`: https://github.com/NixOS/nixpkgs/blob/538a698388eb5ab1209c658e9223fa81ae255a6f/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L165-L181

@thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154203
