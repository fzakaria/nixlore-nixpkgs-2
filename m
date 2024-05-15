From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Add systemd startup notification
Date: Wed, 15 May 2024 21:12:32 +0000
Message-ID: <250638.r2058979503@nixpkgs.nixlore.dev>
In-Reply-To: <250638@nixpkgs.nixlore.dev>
References: <250638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250638#pullrequestreview-2058979503
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with my test setup from https://git.lix.systems/lix-project/keycloak-allowban-plugin

```
May 15 21:05:31 nixos keycloak-start[564]: 2024-05-15 21:05:31,453 INFO  [io.quarkiverse.systemd.notify.runtime.SystemdNotifyRecorder] (main) Notifying systemd about service start-up completion...
May 15 21:05:31 nixos keycloak-start[564]: 2024-05-15 21:05:31,568 DEBUG [java.lang.ProcessBuilder] (main) ProcessBuilder.start(): pid: 686, dir: null, cmd: "systemd-notify": java.lang.RuntimeException: ProcessBuilder.start() debug
May 15 21:05:31 nixos keycloak-start[564]:         at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1147)
May 15 21:05:31 nixos keycloak-start[564]:         at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1089)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkiverse.systemd.notify.runtime.SystemdNotifyRecorder.sdNotify(SystemdNotifyRecorder.java:32)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkiverse.systemd.notify.runtime.SystemdNotifyRecorder.onQuarkusStarted(SystemdNotifyRecorder.java:24)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.deployment.steps.SystemdNotifyProcessor$onQuarkusStarted521469640.deploy_0(Unknown Source)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.deployment.steps.SystemdNotifyProcessor$onQuarkusStarted521469640.deploy(Unknown Source)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.runner.ApplicationImpl.doStart(Unknown Source)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.runtime.Application.start(Application.java:101)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.runtime.ApplicationLifecycleManager.run(ApplicationLifecycleManager.java:111)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.runtime.Quarkus.run(Quarkus.java:71)
May 15 21:05:31 nixos keycloak-start[564]:         at org.keycloak.quarkus.runtime.KeycloakMain.start(KeycloakMain.java:117)
May 15 21:05:31 nixos keycloak-start[564]:         at org.keycloak.quarkus.runtime.cli.command.AbstractStartCommand.run(AbstractStartCommand.java:33)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine.executeUserObject(CommandLine.java:2026)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine.access$1500(CommandLine.java:148)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2461)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine$RunLast.handle(CommandLine.java:2453)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine$RunLast.handle(CommandLine.java:2415)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2273)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine$RunLast.execute(CommandLine.java:2417)
May 15 21:05:31 nixos keycloak-start[564]:         at picocli.CommandLine.execute(CommandLine.java:2170)
May 15 21:05:31 nixos keycloak-start[564]:         at org.keycloak.quarkus.runtime.cli.Picocli.parseAndRun(Picocli.java:125)
May 15 21:05:31 nixos keycloak-start[564]:         at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:107)
May 15 21:05:31 nixos keycloak-start[564]:         at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
May 15 21:05:31 nixos keycloak-start[564]:         at java.base/java.lang.reflect.Method.invoke(Method.java:580)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:62)
May 15 21:05:31 nixos keycloak-start[564]:         at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:33)
May 15 21:05:31 nixos systemd[1]: Started keycloak.service.
May 15 21:05:31 nixos keycloak-start[564]: 2024-05-15 21:05:31,596 INFO  [io.quarkiverse.systemd.notify.runtime.SystemdNotifyRecorder] (main) Called systemd-notify with state (READY=1)
```

I have applied my review suggestion to your branch and tested that it builds a config using oauth2-proxy. Given that I can't see a test for it, I am going to take your word that oauth2-proxy works, and I have verified that my modification is no-functional-change.

Thanks for the contribution!

Reviewed-by: lf- <lf-@users.noreply.github.com>
