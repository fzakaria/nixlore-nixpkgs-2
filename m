From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Tue, 05 Jan 2021 12:13:36 +0000
Message-ID: <108389.c754599175@nixpkgs.nixlore.dev>
In-Reply-To: <108389@nixpkgs.nixlore.dev>
References: <108389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108389#issuecomment-754599175
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idea-ultimate (with dwm as window manager) exits with following error, after some interactions:

```
$> idea-ultimate 
OpenJDK 64-Bit Server VM warning: Option UseConcMarkSweepGC was deprecated in version 9.0 and will likely be removed in a future release.
2021-01-05 13:11:38,427 [   2642]   WARN - llij.ide.plugins.PluginManager - Problems found loading plugins:
  The BashSupport (id=BashSupport, path=~/.local/share/JetBrains/IntelliJIdea2020.3/BashSupport, version=1.8.0.202) plugin Plugin 'BashSupport' (version '1.8.0.202') is not compatible with the current version of the IDE, because it requires build 202.* or older but the current build is IU-203.6682.168
  The NixIDEA (id=nix-idea, path=~/.local/share/JetBrains/IntelliJIdea2020.3/NixIDEA, version=0.3.0.3) plugin Plugin 'NixIDEA' (version '0.3.0.3') is not compatible with the current version of the IDE, because it requires build 202.* or older but the current build is IU-203.6682.168 
2021-01-05 13:11:39,730 [   3945]   WARN - Container.ComponentManagerImpl - Do not use constructor injection (requestorClass=de.espend.idea.php.toolbox.remote.RemoteListenerComponent) 
2021-01-05 13:11:54,188 [  18403]   WARN - tartup.impl.StartupManagerImpl - Activities registered via registerPostStartupActivity must be dumb-aware: org.jetbrains.plugins.scala.lang.psi.impl.toplevel.synthetic.SyntheticClassesListener$$Lambda$2042/0x0000000101c32440@77cd00d 
2021-01-05 13:11:54,327 [  18542]   WARN -                 Symfony-Plugin - missing at least one container file 
[xcb] Unknown sequence number while appending request
[xcb] Most likely this is a multi-threaded client and XInitThreads has not been called
[xcb] Aborting, sorry about that.
java: xcb_io.c:153: append_pending_request: Assertion `!xcb_xlib_unknown_seq_number' failed.
/nix/store/2zjp1i1k6m4drys56cbcbaz0mhxpml3i-idea-ultimate-2020.3.1/idea-ultimate-2020.3.1/bin/idea.sh: line 230: 246753 Aborted                 (core dumped) "$JAVA_BIN" -classpath "$CLASSPATH" ${VM_OPTIONS} "-XX:ErrorFile=$HOME/java_error_in_idea_%p.log" "-XX:HeapDumpPath=$HOME/java_error_in_idea_.hprof" "-Didea.vendor.name=${PRODUCT_VENDOR}" "-Didea.paths.selector=${PATHS_SELECTOR}" "-Djb.vmOptionsFile=$VM_OPTIONS_FILE" ${IDE_PROPERTIES_PROPERTY} -Didea.jre.check=true com.intellij.idea.Main "$@"
```
