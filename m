From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mjolnir: init at v0.1.17
Date: Sat, 29 May 2021 07:57:40 +0000
Message-ID: <124855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124855
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/matrix-org/mjolnir

The #123879 PR only added the Synapse module. This PR packages the core of the bot.

###### Manual Testing Performed

This is the trace of execution for mjolnir. Note that I haven't configured it properly, hence the crash, but note that there are a few info lines before the error indicating that the bot was initialized successfully.
```
$ NODE_CONFIG_DIR=/home/sumner/tmp ./result/bin/mjolnir
Sat, 29 May 2021 07:55:09 GMT [INFO] [index] Starting bot...
Sat, 29 May 2021 07:55:09 GMT [INFO] [MatrixLiteClient (REQ-1)] GET https://matrix.sumnerevans.com/_matrix/client/r0/joined_rooms
Sat, 29 May 2021 07:55:09 GMT [INFO] [index] Resolving protected rooms...
Sat, 29 May 2021 07:55:09 GMT [INFO] [index] Resolving management room...
Sat, 29 May 2021 07:55:09 GMT [INFO] [MatrixLiteClient (REQ-2)] GET https://matrix.sumnerevans.com/_matrix/client/r0/directory/room/%23moderators%3Asumnerevans.org
Sat, 29 May 2021 07:55:10 GMT [ERROR] [MatrixLiteClient (REQ-2)] { errcode: 'M_UNKNOWN', error: 'Internal server error' }
(node:924623) UnhandledPromiseRejectionWarning: #<IncomingMessage>
(Use `node --trace-warnings ...` to show where the warning was created)
(node:924623) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
(node:924623) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124855
base-commit: 152987dec4203eec9cdfa59bcfb2d68e865af09d
