From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Builds using Go from nixpkgs are not bitwise identical to builds using official Go releases
Date: Tue, 01 Jun 2021 10:53:04 +0000
Message-ID: <125198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125198
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Programs built using Go 1.16.4 from nixpkgs are not bitwise identical to builds using official Go releases.

**To Reproduce**

Run the following steps on macOS, some Linux distro, Windows, etc. with Go 1.16.4 installed from official releases. E.g. download using
```
go install golang.org/dl/go1.16.4@v0.0.0-20210506185525-b8dea299038d
go1.16.4 download
export GOROOT=$HOME/sdk/go1.16.4
export PATH=$GOROOT/bin:$PATH
```
Then repeat the same steps using Go 1.16.4 from nixpkgs.

1. Ensure that Go builds are reproducible
   ```
   # Disable external tool invocations (e.g. gcc and ld).
   export CGO_ENABLED=0 GO_EXTLINK_ENABLED=0
   # Trim absolute paths.
   export GOFLAGS=-trimpath
   # Target the same OS and arch.
   export GOOS=linux GOARCH=amd64
   ```
2. Set up a simple Go module.
   ```
   mkdir nixpkgs-reproduce && cd nixpkgs-reproduce
   go mod init example.com/main
   cat >main.go <<EOF
   package main
   
   func main() {
   	println("hello world")
   }
   EOF
   ```
3. Run `go build` and verify checksum.
   ```
   go build -o main
   shasum main
   ```
**Expected behavior**

SHA sum is the same across all machines. Installing Go using Nix should not change that.
```
873247e1d242ff1e61abdcd7ce40bf91ea379187  main
```
**Actual behavior**

When using Go 1.16.4 from nixpkgs the SHA sum is different.
```
e204421146b8f1c50af743694370625cca773a3e  main
```
```diff
251,254c251,254
< 00000fa0: 5300 0000 0400 0000 476f 0000 5851 7678  S.......Go..XQvx
< 00000fb0: 6e37 2d65 514b 4472 7a5a 3171 6a36 3950  n7-eQKDrzZ1qj69P
< 00000fc0: 2f42 6533 6459 7538 3148 5378 6538 6668  /Be3dYu81HSxe8fh
< 00000fd0: 516e 5356 572f 4335 736b 7347 794e 5533  QnSVW/C5sksGyNU3
---
> 00000fa0: 5300 0000 0400 0000 476f 0000 4c59 5153  S.......Go..LYQS
> 00000fb0: 486a 3754 3250 4533 5573 4848 6f63 5359  Hj7T2PE3UsHHocSY
> 00000fc0: 2f4b 3676 7342 736d 736d 4f72 4631 666e  /K6vsBsmsmOrF1fn
> 00000fd0: 544b 4445 462f 4335 736b 7347 794e 5533  TKDEF/C5sksGyNU3
```
At least for a simple “hello world” only Go Build ID is different. Edit: looking at the patches, that’s not limited to just build ID since there are some minor changes in standard library.

See also ~~https://github.com/golang/go/issues/34186~~ and https://github.com/golang/go/blob/3b770f2ccb1fa6fecc22ea822a19447b10b70c5c/src/cmd/go/internal/work/buildid.go#L22-L93

**Notify maintainers**

>Please @ people who are in the `meta.maintainers` list of the offending package or module.
>If in doubt, check `git blame` for whoever last touched something.

I don’t think I should ping everyone in [teams.golang.members](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/maintainers/team-list.nix#L73-L86).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125198
