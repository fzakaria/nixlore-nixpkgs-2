From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.284.0 -> 2.285.1
Date: Thu, 02 Dec 2021 23:12:36 +0000
Message-ID: <148342.c985076625@nixpkgs.nixlore.dev>
In-Reply-To: <148342@nixpkgs.nixlore.dev>
References: <148342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148342#issuecomment-985076625
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [ofborg build on `aarch64-linux`]((https://logs.nix.ci/?key=nixos/nixpkgs.148342&attempt_id=2f0e64bf-be85-4a66-8f65-2950bb8a62c7)) did not succeed due to a failing test:

```
  [xUnit.net 00:00:03.68]     GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNodeRuntimeVersionInAlpineContainerAsync [FAIL]
    X GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNodeRuntimeVersionInAlpineContainerAsync [9ms]
EXEC : error Message:  [/build/source/src/dir.proj]
     System.NotSupportedException : JavaScript Actions in Alpine containers are only supported on x64 Linux runners. Detected Linux Arm64
    Stack Trace:
       at GitHub.Runner.Worker.Handlers.ContainerStepHost.DetermineNodeRuntimeVersion(IExecutionContext executionContext, String preferredVersion) in /build/source/src/Runner.Worker/Handlers/StepHost.cs:line 149
     at GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNodeRuntimeVersionInAlpineContainerAsync() in /build/source/src/Test/L0/Worker/StepHostL0.cs:line 75
  --- End of stack trace from previous location where exception was thrown ---
```

Ignored the respective test.
