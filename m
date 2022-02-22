From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TS3Client crashes on accessing the microphone
Date: Tue, 22 Feb 2022 16:46:48 +0000
Message-ID: <161395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161395
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After switching from 21.11 to unstable and a clean reboot ts3client crashes as soon as it tries to access the microphone.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Switch to current unstable
2. open ts3client
3. connect to a server or click Options -> Recording  ->Test 

### Expected behavior
Not crash when using microphone

### Screenshots
Attached the coredump i am receiving.
[coredump.txt](https://github.com/NixOS/nixpkgs/files/8118418/coredump.txt)

### Additional context
I am using pipewire in this context, but i can't circumscribe the issue on pipewire as other applications still work and are able to record without issues, also switching pipewire out and use pulseaudio seem not to solve the issue.

I tried to overlay the package with libForQt512 (just playing around with it) as one of the differences between stable and unstable are version changes on qt libraries. But that did not fix anything.

I have also tried the flatpack version, to check it there is something wrong with my pipewire config, but the flatpack version runs fine.

Switching back the nixpkg from unstable to 21.11 and rebooting fixes the issue, so at least would tackle it down to changes related with changes in unstable.

As stable and unstable ship the same ts3client version it has to be somehow related in between, or (hopefully not) just on my machine. I would not rule out that the issue is somewhere on my side. 

### Notify maintainers
@nathanielbaxter @lukegb


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[shawn@pointalpha:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.101, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161395
