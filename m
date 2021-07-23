From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Fri, 23 Jul 2021 11:53:49 +0000
Message-ID: <130699.c885586069@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-885586069
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed in SteamLinuxRuntime_soldier depot 0.20210723.18, currently available in the `client_beta` branch. The status of today's versions should be:

* `previous_release`: 0.20210415.x, works
* default branch: 0.20210629.0, doesn't work on NixOS
* `client_beta`: 0.20210723.18, works

The 0.20210723.18 build, or a later version, will be committed to the default branch when more people have had a chance to try it and check for regressions.

The fixed version looks like this (or newer):

```
$ cat ~/SteamLibrary/steamapps/common/SteamLinuxRuntime_soldier/VERSIONS.txt 
#Name	Version		Runtime	Runtime_Version	Comment
depot	0.20210723.18			# Overall version number
pressure-vessel	0.20210722.0			
scripts	v0.20210722.0-0-gb142f90			# Entry point scripts, etc.
soldier	0.20210719.0	soldier	0.20210719.0	# soldier_platform_0.20210719.0/
```

If you are still getting the error `bwrap: execvp .../pressure-vessel-adverb: No such file or directory` with a fixed version, please comment on https://github.com/ValveSoftware/steam-runtime/issues/431 with [full details](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/reporting-steamlinuxruntime-bugs.md#essential-information).

If you experience different problems with Proton 5.13+, please open a separate issue.
