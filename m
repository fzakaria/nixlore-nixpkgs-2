From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 1.0.5 -> 1.1.1, use ya.make
Date: Sat, 28 Jan 2023 20:54:18 +0000
Message-ID: <208317.c1407486013@nixpkgs.nixlore.dev>
In-Reply-To: <208317@nixpkgs.nixlore.dev>
References: <208317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208317#issuecomment-1407486013
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building branch on aarch64-darwin, but it's failing on an IOError message. Any tips on what needs to change?
```
...
Debug: Timer get_version_info, stage vcs info: 0.0197620391846
Debug: Use conf from /private/tmp/nix-build-python3.10-catboost-1.1.1.drv-0/source/build/external_resources/ymake/resources.json
Debug: ymake: try to fetch by {'linux-ppc64le': {'uri': 'sbr:3713891164'}, 'darwin-arm64': {'uri': 'sbr:3713897652'}, 'darwin': {'uri': 'sbr:3713898277'}, 'win32-clang-cl': {'uri': 'sbr:3713894652'}, 'linux': {'uri': 'sbr:3713894735'}} for 'darwin'
Debug: ymake: will use 'darwin' platform
Debug: Fetching 3713898277 from sbr:3713898277 to /nix/store/k33axkj5vvq35b7iyq5njpf52ysl613s-catboost-ya-cache-1.1.1/tools/v3/3713898277 dir, post_process=0)
Debug: Use conf from /private/tmp/nix-build-python3.10-catboost-1.1.1.drv-0/source/build/mapping.conf.json
Debug: Running future at __exit__: ({'pattern': 'VCS', 'resource': 'base64:vcs.json:ewogICAgIkFSQ0FESUFfUEFUQ0hfTlVNQkVSIjogMCwKICAgICJBUkNBRElBX1NPVVJDRV9IR19IQVNIIjogIjA1NzcyMTU2NjQ5MDE1MzI4NjA2MDY1MTIwOTAwODI0MDI0MzEwNDIiLAogICAgIkFSQ0FESUFfU09VUkNFX0xBU1RfQVVUSE9SIjogIm9yZGluYWwiLAogICAgIkFSQ0FESUFfU09VUkNFX0xBU1RfQ0hBTkdFIjogLTEsCiAgICAiQVJDQURJQV9TT1VSQ0VfUEFUSCI6ICIiLAogICAgIkFSQ0FESUFfU09VUkNFX1JFVklTSU9OIjogLTEsCiAgICAiQVJDQURJQV9TT1VSQ0VfVVJMIjogIiIsCiAgICAiQVJDQURJQV9UQUciOiAiIiwKICAgICJCUkFOQ0giOiAidW5rbm93bi12Y3MtYnJhbmNoIiwKICAgICJCVUlMRF9EQVRFIjogIjIwMjMtMDEtMjhUMjA6NDU6NDYuMDAwMDAwWiIsCiAgICAiQlVJTERfSE9TVCI6ICJNYWNCb29rIiwKICAgICJCVUlMRF9USU1FU1RBTVAiOiAxNjc0OTM4NzQ2LAogICAgIkJVSUxEX1VTRVIiOiAiVW5rbm93biB1c2VyIiwKICAgICJESVJUWSI6ICIiLAogICAgIlBST0dSQU1fVkVSU0lPTiI6ICJBcmMgaW5mbzpcbiAgICBCcmFuY2g6IHVua25vd24tdmNzLWJyYW5jaFxuICAgIENvbW1pdDogMDU3NzIxNTY2NDkwMTUzMjg2MDYwNjUxMjA5MDA4MjQwMjQzMTA0MlxuICAgIEF1dGhvcjogb3JkaW5hbFxuICAgIFN1bW1hcnk6IE5vIFZDU1xuXG5PdGhlciBpbmZvOlxuICAgIEJ1aWxkIGJ5OiBVbmtub3duIHVzZXJcbiAgICBUb3Agc3JjIGRpcjogXG4gICAgVG9wIGJ1aWxkIGRpcjogL3ByaXZhdGUvdG1wL25peC1idWlsZC1weXRob24zLjEwLWNhdGJvb3N0LTEuMS4xLmRydi0wL3RtcC5NQXRURlFyb1l0L2J1aWxkXG4gICAgSG9zdG5hbWU6IE1hY0Jvb2tcbiAgICBIb3N0IGluZm9ybWF0aW9uOiBcbiAgICAgICAgRGFyd2luIE1hY0Jvb2sgMjIuMi4wIERhcndpbiBLZXJuZWwgVmVyc2lvbiAyMi4yLjA6IEZyaSBOb3YgMTEgMDI6MDQ6NDQgUFNUIDIwMjI7IHJvb3Q6eG51LTg3OTIuNjEuMn40L1JFTEVBU0VfQVJNNjRfVDgxMDMgeDg2XzY0XG5cbiAgICAiLAogICAgIlNDTV9EQVRBIjogIkFyYyBpbmZvOlxuICAgIEJyYW5jaDogdW5rbm93bi12Y3MtYnJhbmNoXG4gICAgQ29tbWl0OiAwNTc3MjE1NjY0OTAxNTMyODYwNjA2NTEyMDkwMDgyNDAyNDMxMDQyXG4gICAgQXV0aG9yOiBvcmRpbmFsXG4gICAgU3VtbWFyeTogTm8gVkNTXG4iLAogICAgIlZDUyI6ICJhcmMiCn0=', 'name': 'vcs'}, None), unwinding (<type 'exceptions.IOError'>, IOError(13, 'Permission denied'), <traceback object at 0x115af6be0>)
Debug: Module "dump_debug" stopped in 0.000028
...
```
