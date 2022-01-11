From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildDotnetModule: wrap executables in preFixup
Date: Tue, 11 Jan 2022 23:38:23 +0000
Message-ID: <154677.c1010464270@nixpkgs.nixlore.dev>
In-Reply-To: <154677@nixpkgs.nixlore.dev>
References: <154677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154677#issuecomment-1010464270
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jackett

  14 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- baget
- btcpayserver
- depotdownloader
- discordchatexporter-cli
- nbxplorer
- netcoredbg
- opentabletdriver
- osu-lazer
- pinta
- python-language-server
- ryujinx
- wasabibackend

`jackett` seems to be failing on it's unit tests, I think it's unrelated (fix: https://github.com/NixOS/nixpkgs/pull/154680):
```
  Failed TestCardigannHtmlAsync [421 ms]
  Error Message:
     Expected: 2019
  But was:  2020

  Stack Trace:
     at Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync() in /build/source/src/Jackett.Test/Common/Indexers/CardigannIndexerHtmlTests.cs:line 58
   at NUnit.Framework.Internal.TaskAwaitAdapter.GenericAdapter`1.BlockUntilCompleted()
   at NUnit.Framework.Internal.MessagePumpStrategy.NoMessagePumpStrategy.WaitForCompletion(AwaitAdapter awaiter)
   at NUnit.Framework.Internal.AsyncToSyncAdapter.Await(Func`1 invoke)
   at NUnit.Framework.Internal.Commands.TestMethodCommand.RunTestMethod(TestExecutionContext context)
   at NUnit.Framework.Internal.Commands.TestMethodCommand.Execute(TestExecutionContext context)
   at NUnit.Framework.Internal.Execution.SimpleWorkItem.<>c__DisplayClass4_0.<PerformWork>b__0()
   at NUnit.Framework.Internal.ContextUtils.<>c__DisplayClass1_0`1.<DoIsolated>b__0(Object _)
```
