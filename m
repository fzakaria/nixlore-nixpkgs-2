From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdm: The Dark Mod fails to start on NixOS 20.09
Date: Sun, 27 Sep 2020 11:31:30 +0000
Message-ID: <98936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98936
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Install pkgs.tdm
2. Execute tdm_updater
3. Execute tdm

**Expected behavior**
tdm starts.

**Actual behaviour**

tdm starts with a black error and has stderr errors such as:
```
----- R_ReloadARBPrograms -----
WARNING:LoadARBProgram: 'glprogs/test.vfp' not found
WARNING:LoadARBProgram: 'glprogs/test.vfp' not found
WARNING:LoadARBProgram: 'glprogs/interaction.vfp' not found
WARNING:LoadARBProgram: 'glprogs/interaction.vfp' not found
glprogs/bumpyEnvironment.vfp 5
glprogs/bumpyEnvironment.vfp 6
WARNING:LoadARBProgram: 'glprogs/ambientLight.vfp' not found
WARNING:LoadARBProgram: 'glprogs/ambientLight.vfp' not found
WARNING:LoadARBProgram: 'glprogs/shadow.vp' not found
glprogs/environment.vfp 3
glprogs/environment.vfp 4
WARNING:LoadARBProgram: 'glprogs/test_direct.vfp' not found
WARNING:LoadARBProgram: 'glprogs/test_direct.vfp' not found
WARNING:LoadARBProgram: 'glprogs/interaction_direct.vfp' not found
WARNING:LoadARBProgram: 'glprogs/interaction_direct.vfp' not foun
```


**Additional context**

It looks like the problem might be that pkgs.tdm and the assets downloaded via tdm_updater are different versions:

```
$ ls -lah $(which tdm)
lrwxrwxrwx 1 root root 60 Jan  1  1970 /run/current-system/sw/bin/tdm -> /nix/store/izddmzwjwv6aaim6kq65lbyax4qp6qf5-tdm-2.07/bin/tdm
$ tail ~/.local/share/tdm/tdm_version_info.txt 
filesize = 17967512

[Version2.08 File thedarkmod.x86]
crc = 38ef5a25
filesize = 18517512

[Version2.08 File TheDarkModx64.exe]
crc = 160957d2
filesize = 19812352
```

** Workaround

`cd ~/.local/share/tdm && steam-run ./thedarkmod.x64`

(Steam isn't actually used for this. This is just a lazy way to run FHS programs.)

**Notify maintainers**
@cizra 

**Metadata**

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tdm
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98936
