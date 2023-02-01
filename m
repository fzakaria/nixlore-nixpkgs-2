From: "fballiano" <fballiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elasticsearch7Plugins.analysis-phonetic crashes devenv
Date: Wed, 01 Feb 2023 11:02:27 +0000
Message-ID: <213951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213951
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've a devenv project that uses elasticsearch7 with 2 plugins pkgs.elasticsearch7Plugins.analysis-icu and pkgs.elasticsearch7Plugins.analysis-phonetic.

pkgs.elasticsearch7Plugins.analysis-icu works fine, but when I add pkgs.elasticsearch7Plugins.analysis-phonetic mo my devenv.nix the whole stack doesn't start anymore.

errors are:
```
09:39:00 elasticsearch.1   | OpenJDK 64-Bit Server VM warning: Option UseConcMarkSweepGC was deprecated in version 9.0 and will likely be removed in a future release.
09:39:01 elasticsearch.1   | [2023-02-01T09:39:01,175][WARN ][o.e.c.l.LogConfigurator  ] [MBP-Fab.local] Some logging configurations have %marker but don't have %node_name. We will automatically add %node_name to the pattern to ease the migration for users who customize log4j2.properties but will stop this behavior in 7.0. You should manually replace `%node_name` with `[%node_name]%marker ` in these locations:
09:39:01 elasticsearch.1   |   /Users/fab/Projects/magento2-devenv/.devenv/state/elasticsearch/config/log4j2.properties
09:39:01 elasticsearch.1   | [2023-02-01T09:39:01,941][INFO ][o.e.n.Node               ] [MBP-Fab.local] version[7.17.4], pid[52152], build[default/tar/79878662c54c886ae89206c685d9f1051a9d6411/2022-05-18T18:04:20.964345128Z], OS[Mac OS X/11.1/x86_64], JVM[Azul Systems, Inc./OpenJDK 64-Bit Server VM/11.0.11/11.0.11+9-LTS]
09:39:01 elasticsearch.1   | [2023-02-01T09:39:01,941][INFO ][o.e.n.Node               ] [MBP-Fab.local] JVM home [/nix/store/gyixx8hdfp7rxk6l4p71msz4ydgyf1rm-zulu11.48.21-ca-jdk-11.0.11/zulu-11.jdk/Contents/Home], using bundled JDK [false]
09:39:01 elasticsearch.1   | [2023-02-01T09:39:01,941][INFO ][o.e.n.Node               ] [MBP-Fab.local] JVM arguments [-Xshare:auto, -Des.networkaddress.cache.ttl=60, -Des.networkaddress.cache.negative.ttl=10, -XX:+AlwaysPreTouch, -Xss1m, -Djava.awt.headless=true, -Dfile.encoding=UTF-8, -Djna.nosys=true, -XX:-OmitStackTraceInFastThrow, -Dio.netty.noUnsafe=true, -Dio.netty.noKeySetOptimization=true, -Dio.netty.recycler.maxCapacityPerThread=0, -Dio.netty.allocator.numDirectArenas=0, -Dlog4j.shutdownHookEnabled=false, -Dlog4j2.disable.jmx=true, -Dlog4j2.formatMsgNoLookups=true, -Djava.locale.providers=SPI,COMPAT, --add-opens=java.base/java.io=ALL-UNNAMED, -XX:+UseConcMarkSweepGC, -XX:CMSInitiatingOccupancyFraction=75, -XX:+UseCMSInitiatingOccupancyOnly, -Djava.io.tmpdir=/var/folders/xd/75gb9_h95vg1xprvtzt3lb640000gn/T/elasticsearch-17161675379563985961, -XX:+HeapDumpOnOutOfMemoryError, -XX:+ExitOnOutOfMemoryError, -XX:HeapDumpPath=data, -XX:ErrorFile=logs/hs_err_pid%p.log, -Xlog:gc*,gc+age=trace,safepoint:file=logs/gc.log:utctime,pid,tags:filecount=32,filesize=64m, -Xms1024m, -Xmx1024m, -XX:MaxDirectMemorySize=536870912, -Des.path.home=/Users/fab/Projects/magento2-devenv/.devenv/state/elasticsearch, -Des.path.conf=/Users/fab/Projects/magento2-devenv/.devenv/state/elasticsearch/config, -Des.distribution.flavor=default, -Des.distribution.type=tar, -Des.bundled_jdk=true]
09:39:03 elasticsearch.1   | [2023-02-01T09:39:03,569][ERROR][o.e.b.ElasticsearchUncaughtExceptionHandler] [MBP-Fab.local] uncaught exception in thread [main]
09:39:03 elasticsearch.1   | org.elasticsearch.bootstrap.StartupException: java.lang.IllegalStateException: failed to load plugin analysis-phonetic while checking for jar hell
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.init(Elasticsearch.java:170) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.execute(Elasticsearch.java:157) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.cli.EnvironmentAwareCommand.execute(EnvironmentAwareCommand.java:77) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.cli.Command.mainWithoutErrorHandling(Command.java:112) ~[elasticsearch-cli-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.cli.Command.main(Command.java:77) ~[elasticsearch-cli-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.main(Elasticsearch.java:122) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.main(Elasticsearch.java:80) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | Caused by: java.lang.IllegalStateException: failed to load plugin analysis-phonetic while checking for jar hell
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.checkBundleJarHell(PluginsService.java:693) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.loadBundles(PluginsService.java:531) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.<init>(PluginsService.java:170) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.node.Node.<init>(Node.java:411) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.node.Node.<init>(Node.java:309) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap$5.<init>(Bootstrap.java:234) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap.setup(Bootstrap.java:234) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap.init(Bootstrap.java:434) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.init(Elasticsearch.java:166) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	... 6 more
09:39:03 elasticsearch.1   | Caused by: java.security.AccessControlException: access denied ("java.io.FilePermission" "/nix/store/1642h3h4l3hwjss4fjm87k9hh7k5mfs4-elasticsearch-analysis-phonetic-7.17.4/plugins/analysis-phonetic/analysis-phonetic-7.17.4.jar" "read")
09:39:03 elasticsearch.1   | 	at java.security.AccessControlContext.checkPermission(AccessControlContext.java:472) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.security.AccessController.checkPermission(AccessController.java:897) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.lang.SecurityManager.checkPermission(SecurityManager.java:322) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.lang.SecurityManager.checkRead(SecurityManager.java:661) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.util.zip.ZipFile.<init>(ZipFile.java:250) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.util.zip.ZipFile.<init>(ZipFile.java:191) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.util.jar.JarFile.<init>(JarFile.java:348) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.util.jar.JarFile.<init>(JarFile.java:319) ~[?:?]
09:39:03 elasticsearch.1   | 	at java.util.jar.JarFile.<init>(JarFile.java:258) ~[?:?]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.jdk.JarHell.checkJarHell(JarHell.java:180) ~[elasticsearch-core-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.checkBundleJarHell(PluginsService.java:689) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.loadBundles(PluginsService.java:531) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.<init>(PluginsService.java:170) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.node.Node.<init>(Node.java:411) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.node.Node.<init>(Node.java:309) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap$5.<init>(Bootstrap.java:234) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap.setup(Bootstrap.java:234) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap.init(Bootstrap.java:434) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.init(Elasticsearch.java:166) ~[elasticsearch-7.17.4.jar:7.17.4]
09:39:03 elasticsearch.1   | 	... 6 more
09:39:03 elasticsearch.1   | uncaught exception in thread [main]
09:39:03 elasticsearch.1   | java.lang.IllegalStateException: failed to load plugin analysis-phonetic while checking for jar hell
09:39:03 elasticsearch.1   | Likely root cause: java.security.AccessControlException: access denied ("java.io.FilePermission" "/nix/store/1642h3h4l3hwjss4fjm87k9hh7k5mfs4-elasticsearch-analysis-phonetic-7.17.4/plugins/analysis-phonetic/analysis-phonetic-7.17.4.jar" "read")
09:39:03 elasticsearch.1   | 	at java.base/java.security.AccessControlContext.checkPermission(AccessControlContext.java:472)
09:39:03 elasticsearch.1   | 	at java.base/java.security.AccessController.checkPermission(AccessController.java:897)
09:39:03 elasticsearch.1   | 	at java.base/java.lang.SecurityManager.checkPermission(SecurityManager.java:322)
09:39:03 elasticsearch.1   | 	at java.base/java.lang.SecurityManager.checkRead(SecurityManager.java:661)
09:39:03 elasticsearch.1   | 	at java.base/java.util.zip.ZipFile.<init>(ZipFile.java:250)
09:39:03 elasticsearch.1   | 	at java.base/java.util.zip.ZipFile.<init>(ZipFile.java:191)
09:39:03 elasticsearch.1   | 	at java.base/java.util.jar.JarFile.<init>(JarFile.java:348)
09:39:03 elasticsearch.1   | 	at java.base/java.util.jar.JarFile.<init>(JarFile.java:319)
09:39:03 elasticsearch.1   | 	at java.base/java.util.jar.JarFile.<init>(JarFile.java:258)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.jdk.JarHell.checkJarHell(JarHell.java:180)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.checkBundleJarHell(PluginsService.java:689)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.loadBundles(PluginsService.java:531)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.plugins.PluginsService.<init>(PluginsService.java:170)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.node.Node.<init>(Node.java:411)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.node.Node.<init>(Node.java:309)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap$5.<init>(Bootstrap.java:234)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap.setup(Bootstrap.java:234)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Bootstrap.init(Bootstrap.java:434)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.init(Elasticsearch.java:166)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.execute(Elasticsearch.java:157)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.cli.EnvironmentAwareCommand.execute(EnvironmentAwareCommand.java:77)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.cli.Command.mainWithoutErrorHandling(Command.java:112)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.cli.Command.main(Command.java:77)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.main(Elasticsearch.java:122)
09:39:03 elasticsearch.1   | 	at org.elasticsearch.bootstrap.Elasticsearch.main(Elasticsearch.java:80)
09:39:03 elasticsearch.1   | For complete error details, refer to the log at /Users/fab/Projects/magento2-devenv/.devenv/state/elasticsearch/logs/elasticsearch.log
09:39:03 system            | elasticsearch.1 stopped (rc=1)
```
### Steps To Reproduce
1. checkout https://github.com/fballiano/magento2-devenv or https://github.com/fballiano/magento2-devenv/blob/main/devenv.nix
2. devenv up

### Notify maintainers

@apeschar @basvandijk

### Metadata
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.1`
 - channels(fab): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213951
