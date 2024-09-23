From: "janmejay" <janmejay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Mon, 23 Sep 2024 15:12:38 +0000
Message-ID: <223593.c2368598992@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-2368598992
X-GitHub-Login: janmejay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to work for me

Idea-community logs present the following error
```
2024-09-23 20:21:57,751 [   3306] SEVERE - #com.github.copilot.lang.agent.RestartableCopilotAgentProcessService - IdeaLoggingEvent[message=Copilot Agent terminated unexpectedly. Exit code: null, throwable=java.lang.RuntimeException: Copilot Agent terminated unexpectedly. Exit code: null
        at com.github.copilot.lang.agent.RestartableCopilotAgentProcessService$BaseDelegateImplementation.onRestartException(RestartableCopilotAgentProcessService.java:258)
        at com.github.copilot.lang.agent.CopilotAgentProcessServiceImpl.handleAgentExceptionLocked(CopilotAgentProcessServiceImpl.java:318)
        at com.github.copilot.lang.agent.CopilotAgentProcessServiceImpl.lambda$executeCommandWithPromise$4(CopilotAgentProcessServiceImpl.java:349)
        at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:572)
        at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:317)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
        at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.io.IOException: Stream closed
        at java.base/java.lang.ProcessBuilder$NullOutputStream.write(ProcessBuilder.java:447)
        at java.base/java.io.OutputStream.write(OutputStream.java:167)
        at java.base/java.io.BufferedOutputStream.flushBuffer(BufferedOutputStream.java:125)
        at java.base/java.io.BufferedOutputStream.implFlush(BufferedOutputStream.java:252)
        at java.base/java.io.BufferedOutputStream.flush(BufferedOutputStream.java:246)
        at com.github.copilot.lang.agent.vscodeRpc.VSCodeJsonRpc.sendBytes(VSCodeJsonRpc.java:77)
        at com.github.copilot.lang.agent.vscodeRpc.VSCodeJsonRpc.sendCommand(VSCodeJsonRpc.java:38)
        at com.github.copilot.lang.agent.CopilotAgentProcessServiceImpl.lambda$executeCommandWithPromise$4(CopilotAgentProcessServiceImpl.java:346)
        ... 5 more
]
```

Copilot plugin was installed (initially) using the regular plugins-section in settings UI and then I followed it up with home-manager refresh with this change to pkgs:
`(jetbrains.plugins.addPlugins jetbrains.idea-community [ "github-copilot" ])`

Is install history (the fact that it was installed the regular way, from settings) expected to cause problems?
