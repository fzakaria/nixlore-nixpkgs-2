From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Sun, 25 Feb 2024 20:55:39 +0000
Message-ID: <232458.c1963058559@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1963058559
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I think I've managed to fix the path issue for `cudaPackages.nsight_systems` in #291471, but now am stuck on a different Qt-related issue, which occurs when I try to run `nsys-ui`:

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

################# ERROR: CrashReporter #################
CrashReporter

Qt initialization failed

Could not find Qt platform plugin
 - Qt plugin search path: /nix/store/9bgz9p97hvg6s5m4z7amcig6bzm9iw4c-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64
 - Qt plugin search path: /nix/store/9bgz9p97hvg6s5m4z7amcig6bzm9iw4c-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64
Application is going to abort
sh: line 1: xmessage: command not found
/nix/store/9bgz9p97hvg6s5m4z7amcig6bzm9iw4c-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/nsys-ui: line 52: 611912 Aborted                 (core dumped) "$NV_AGORA_PATH/CrashReporter" --hide-stack "NVIDIA Nsight Systems" "NsightSystems" "2023.2.3 (Build 2023.2.3.1004-33186433v0)" "$NV_QUADD_PATH" "$@"
```

@graham33 , since you fixed Qt issues in cudatoolkit, wondering if you have an idea here?

It seems like somehow the Qt plugin search path is not set correctly by `wrapQtAppsHook`.
