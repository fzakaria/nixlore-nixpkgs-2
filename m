From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: define used hook variables
Date: Sat, 11 Dec 2021 00:33:44 +0000
Message-ID: <150080.c991391795@nixpkgs.nixlore.dev>
In-Reply-To: <150080@nixpkgs.nixlore.dev>
References: <150080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150080#issuecomment-991391795
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your point about the maven variables.
Could we strike a balance and just define the variables always used?

I would then remove the following
```
# haskell specific variables
declare -a preSetupCompilerEnvironmentHooks preCompileBuildDriverHooks preHaddockHooks
declare -a postSetupCompilerEnvironmentHooks postCompileBuildDriverHooks postHaddockHooks
declare preSetupCompilerEnvironment preCompileBuildDriver preHaddock
declare postSetupCompilerEnvironment postCompileBuildDriver postHaddock
# maven
declare -a preSetupPhaseHooks
declare -a postSetupPhaseHooks
declare preSetup
declare postSetup
# misc
declare -a preRebuildHooks
declare preRebuild
```

(and leave it at the discretion of the specific packages to define the missing variables).

This way potentially if the bash empty array triggering `-u` ever gets fixed, we can remove the weird syntax in a relatively easy way.

I have opened an issue on that shell and the inconsistent behavior with bash is being fixed and should be available soon. The shell in question is [oil](github.com/oilshell/oil)

Flexible on this, feel free to let me know what you think.
