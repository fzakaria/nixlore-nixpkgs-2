From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Sun, 23 Apr 2023 05:49:34 +0000
Message-ID: <223593.c1518950837@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1518950837
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled nixpkgs, checked out the PR and built it with `NIXPKGS_ALLOW_UNFREE=1 nix-build -A jetbrains.clion`. I ran the resulted binary.

For a short time the github copilot icon was showing, but then it was crossed out again.
I got theses errors:

```
Exception in thread "DefaultDispatcher-worker-21" com.intellij.openapi.progress.ProcessCanceledException
        at com.intellij.openapi.progress.EmptyProgressIndicatorBase.checkCanceled(EmptyProgressIndicatorBase.java:57)
        at com.jetbrains.cidr.lang.parser.OCParser.computeSyncWithEDTPriority(OCParser.java:369)
        at com.jetbrains.cidr.lang.parser.OCParser.parse(OCParser.java:214)
        at com.jetbrains.cidr.lang.parser.OCFileElementType.parseContents(OCFileElementType.java:23)
        at com.intellij.psi.impl.source.tree.LazyParseableElement.lambda$ensureParsed$2(LazyParseableElement.java:185)
        at com.intellij.psi.impl.DebugUtil.performPsiModification(DebugUtil.java:481)
        at com.intellij.psi.impl.source.tree.LazyParseableElement.ensureParsed(LazyParseableElement.java:184)
        at com.intellij.psi.impl.source.tree.LazyParseableElement.getFirstChildNode(LazyParseableElement.java:236)
        at com.intellij.psi.impl.source.tree.CompositeElement.findLeafElementAt(CompositeElement.java:126)
        at com.intellij.psi.impl.source.tree.CompositeElement.findLeafElementAt(CompositeElement.java:33)
        at com.intellij.psi.AbstractFileViewProvider.findElementAt(AbstractFileViewProvider.java:242)
        at com.intellij.psi.AbstractFileViewProvider.findElementAt(AbstractFileViewProvider.java:212)
        at com.jetbrains.cidr.lang.psi.impl.OCFileImpl.findElementAt(OCFileImpl.java:79)
        at com.intellij.ide.navigationToolbar.StructureAwareNavBarModelExtension.getLeafElement(StructureAwareNavBarModelExtension.kt:37)
        at com.intellij.ide.navbar.actions.DefaultNavBarItemDataRule$getData$1.invoke(DefaultNavBarItemDataRule.kt:24)
        at com.intellij.ide.navbar.actions.DefaultNavBarItemDataRule$getData$1.invoke(DefaultNavBarItemDataRule.kt:24)
        at com.intellij.ide.navbar.impl.DefaultNavBarItemProviderKt.fromOldExtensions(DefaultNavBarItemProvider.kt:135)
        at com.intellij.ide.navbar.actions.DefaultNavBarItemDataRule.getData(DefaultNavBarItemDataRule.kt:24)
        at com.intellij.ide.navbar.actions.DefaultNavBarItemDataRule.getData(DefaultNavBarItemDataRule.kt:17)
        at com.intellij.ide.impl.DataManagerImpl.getRulesData(DataManagerImpl.java:210)
        at com.intellij.ide.impl.DataManagerImpl.lambda$getDataRuleInner$8(DataManagerImpl.java:183)
        at com.intellij.ide.impl.DataManagerImpl.getDataFromRuleInner(DataManagerImpl.java:112)
        at com.intellij.ide.impl.DataManagerImpl.getDataFromRulesInner(DataManagerImpl.java:99)
        at com.intellij.ide.impl.DataManagerImpl.getDataFromRules(DataManagerImpl.java:67)
        at com.intellij.openapi.actionSystem.impl.PreCachedDataContext.getData(PreCachedDataContext.java:172)
        at com.intellij.openapi.actionSystem.impl.PreCachedDataContext$InjectedDataContext.getData(PreCachedDataContext.java:382)
        at com.intellij.openapi.actionSystem.DataKey.getData(DataKey.java:63)
        at com.intellij.ide.navbar.ide.NavBarServiceKt.contextModelInner(NavBarService.kt:152)
        at com.intellij.ide.navbar.ide.NavBarServiceKt.access$contextModelInner(NavBarService.kt:1)
        at com.intellij.ide.navbar.ide.NavBarServiceKt$contextModel$2.invoke(NavBarService.kt:136)
        at com.intellij.ide.navbar.ide.NavBarServiceKt$contextModel$2.invoke(NavBarService.kt:135)
        at com.intellij.openapi.application.rw.InternalReadAction.insideReadAction(InternalReadAction.kt:108)
        at com.intellij.openapi.application.rw.InternalReadAction.access$insideReadAction(InternalReadAction.kt:15)
        at com.intellij.openapi.application.rw.InternalReadAction$tryReadCancellable$1.invoke(InternalReadAction.kt:92)
        at com.intellij.openapi.application.rw.InternalReadAction$tryReadCancellable$1.invoke(InternalReadAction.kt:91)
        at com.intellij.openapi.progress.CancellationKt.withCurrentJob$lambda$0(cancellation.kt:17)
        at com.intellij.openapi.progress.Cancellation.withCurrentJob(Cancellation.java:60)
        at com.intellij.openapi.progress.CancellationKt.withCurrentJob(cancellation.kt:17)
        at com.intellij.openapi.progress.CancellationKt.executeWithJobAndCompleteIt(cancellation.kt:126)
        at com.intellij.openapi.application.rw.CancellableReadActionKt.cancellableReadActionInternal$lambda$1$lambda$0(cancellableReadAction.kt:49)
        at com.intellij.openapi.application.impl.ApplicationImpl.tryRunReadAction(ApplicationImpl.java:1102)
        at com.intellij.openapi.application.rw.CancellableReadActionKt.cancellableReadActionInternal$lambda$1(cancellableReadAction.kt:47)
        at com.intellij.openapi.progress.util.ProgressIndicatorUtilService.runActionAndCancelBeforeWrite(ProgressIndicatorUtilService.java:63)
        at com.intellij.openapi.progress.util.ProgressIndicatorUtils.runActionAndCancelBeforeWrite(ProgressIndicatorUtils.java:129)
        at com.intellij.openapi.application.rw.CancellableReadActionKt.cancellableReadActionInternal(cancellableReadAction.kt:45)
        at com.intellij.openapi.application.rw.InternalReadAction.tryReadCancellable(InternalReadAction.kt:91)
        at com.intellij.openapi.application.rw.InternalReadAction.access$tryReadCancellable(InternalReadAction.kt:15)
        at com.intellij.openapi.application.rw.InternalReadAction$tryReadAction$2.invoke(InternalReadAction.kt:77)
        at com.intellij.openapi.application.rw.InternalReadAction$tryReadAction$2.invoke(InternalReadAction.kt:72)
        at com.intellij.openapi.progress.CancellationKt.withCurrentJob$lambda$0(cancellation.kt:17)
        at com.intellij.openapi.progress.Cancellation.withCurrentJob(Cancellation.java:60)
        at com.intellij.openapi.progress.CancellationKt.withCurrentJob(cancellation.kt:17)
        at com.intellij.openapi.progress.CoroutinesKt.blockingContext(coroutines.kt:193)
        at com.intellij.openapi.application.rw.InternalReadAction.tryReadAction(InternalReadAction.kt:72)
        at com.intellij.openapi.application.rw.InternalReadAction.readLoop(InternalReadAction.kt:64)
        at com.intellij.openapi.application.rw.InternalReadAction.access$readLoop(InternalReadAction.kt:15)
        at com.intellij.openapi.application.rw.InternalReadAction$runReadAction$4.invokeSuspend(InternalReadAction.kt:43)
        at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:33)
        at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:106)
        at kotlinx.coroutines.scheduling.CoroutineScheduler.runSafely(CoroutineScheduler.kt:570)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.executeTask(CoroutineScheduler.kt:750)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.runWorker(CoroutineScheduler.kt:677)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.run(CoroutineScheduler.kt:664)
        Suppressed: kotlinx.coroutines.DiagnosticCoroutineContextException: [CoroutineName(com.intellij.ide.navbar.ide.NavBarService), StandaloneCoroutine{Cancelling}@342edfa7, LimitedDispatcher@43eafa7]
```

and

```
2023-04-23 07:44:35,164 [  45887]   WARN - #com.github.copilot.lang.agent.AgentGitHubService - error retrieving device code
org.jetbrains.concurrency.MessageError: service is unavailable
```

Did I miss something? (I'm relatively new to NixOS)
