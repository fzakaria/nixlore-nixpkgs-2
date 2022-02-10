From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitHub runner failing
Date: Thu, 10 Feb 2022 14:11:05 +0000
Message-ID: <158970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158970
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to configure GitHub runner fails

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start a shell with `github-runner`
  ```sh
  nix-shell -p github-runner
  ```
2. Configure with `github-runner`
  ```sh
  config.sh
  ```

### Expected behavior
Configure a Github runner

### Screenshots
Error:
```
touch: cannot touch '.env': Permission denied
./env.sh: line 37: .path: Permission denied
./env.sh: line 32: .env: Permission denied
./env.sh: line 32: .env: Permission denied
Unhandled exception. System.UnauthorizedAccessException: Access to the path '/nix/store/5mfdyxrakk7vl50szz9pfly1j53vbawr-github-runner-2.287.1/_diag' is denied.
 ---> System.IO.IOException: Permission denied
   --- End of inner exception stack trace ---
   at System.IO.FileSystem.CreateDirectory(String fullPath)
   at System.IO.Directory.CreateDirectory(String path)
   at GitHub.Runner.Common.HostTraceListener..ctor(String logFileDirectory, String logFilePrefix, Int32 pageSizeLimit, Int32 retentionDays)
   at GitHub.Runner.Common.HostContext..ctor(String hostType, String logFile)
   at GitHub.Runner.Listener.Program.Main(String[] args)
/nix/store/5mfdyxrakk7vl50szz9pfly1j53vbawr-github-runner-2.287.1/lib/config.sh: line 81: 11937 Aborted
```
### Additional context
Unsure if this is how the Runner is supposed to be used.

### Notify maintainers
@veehaitch @newAM 

### Metadata

```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4cx98f94l8a27rn3fgi4c54mvvivvk0z-nix-info
copying path '/nix/store/4cx98f94l8a27rn3fgi4c54mvvivvk0z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-97-generic, Ubuntu, 20.04.3 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158970
