From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Fri, 25 Dec 2020 13:16:27 +0000
Message-ID: <107547.c751248197@nixpkgs.nixlore.dev>
In-Reply-To: <107547@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#issuecomment-751248197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### nix-review output

11 packages marked as broken and skipped:
aldor foo-yc20 jboss junit junixsocket octave-jit openfire pig plm purePackages.faust spark

2 packages failed to build:
graalvm8 jvmci8

251 packages built:
DisnixWebService alchemy alda ammonite ammonite_2_12 apache-directory-studio apache-flex-sdk apktool arduino arduino-core asciidoc-full-with-plugins asciidoctorj aspectj astrolabe-generator atlassian-cli avro-tools aws_mturk_clt awstats axis2 basex bfg-repo-cleaner bftools bitwig-studio bitwig-studio1 bitwig-studio2 bloop boot briss ccemux cfr checkstyle clojure-lsp clooj closurecompiler confluent-platform coursier davmail dbeaver dex2jar ditaa ec2_api_tools emem emscripten epubcheck ergo exhibitor faust faust2alqt faust2alsa faust2csound faust2firefox faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faustlive flexibee flink flink_1_5 flyway frostwire frostwire-bin gama ganttproject-bin geoipjava gitAndTools.subgit gogui gpsprune graylog gremlin-console groove groovy h2 haskellPackages.hzk haxePackages.hxjava hsqldb html5validator hydraAntLogger imagej ino ipscan jadx jameica jbake jbidwatcher jd-gui jdiskreport jdk jre_headless jedit jflex jicofo jing jitsi-videobridge jmeter jnetmap josm jre_minimal jruby jugglinglab jython kapitonov-plugins-pack key keycloak kodi kodi-gbm kodi-wayland kodiGBM kodiPlain kodiPlainWayland kodiPlugins.inputstream-adaptive kodiPlugins.joystick kodiPlugins.kodi-platform kodiPlugins.pvr-hdhomerun kodiPlugins.pvr-hts kodiPlugins.pvr-iptvsimple kodiPlugins.steam-controller kodiPlugins.vfs-libarchive kodiPlugins.vfs-sftp kotlin ktlint languagetool leiningen leo3-bin liquibase logisim logstash logstash6-oss logstash7 logstash7-oss lumo ma1sd macse makemkv martyr marvin mediathekview metabase metals micronaut mill minc_widgets mindustry mindustry-server minecraft minecraft-server mkgmap mkgmap-splitter mooSpace msgviewer munin mxisd nailgun netlogo nexus octave octaveFull omegat opa open-ecard openapi-generator-cli openapi-generator-cli-unstable openems opengrok openjdk15-bootstrap openjfx15 openjump papermc perl530Packages.NetZooKeeper perl532Packages.NetZooKeeper picard-tools picolisp plantuml plantuml-server portmod prometheus-jmx-httpserver python37Packages.databricks-connect python37Packages.python-csxcad python37Packages.python-openems python37Packages.sphinxcontrib_plantuml python38Packages.databricks-connect python38Packages.python-csxcad python38Packages.python-openems python38Packages.sphinxcontrib_plantuml python39Packages.databricks-connect python39Packages.python-csxcad python39Packages.python-openems python39Packages.sphinxcontrib_plantuml quantomatic rascal riemann runelite saxon saxon-he saxonb saxonb_9_1 sbt sbt-extras sbt-with-scala-native scalafmt schemaspy selendroid selenium-server-standalone seyren shattered-pixel-dungeon signal-cli smc snpeff soapui solr sonar-scanner-cli spring spring-boot-cli springLobby squirrel-sql sshoogr stm32cubemx storm subsonic swagger-codegen swingsane swt tabula tambura teensyduino tessera tomcat-native tomcat_connectors tr-patcher tuxguitar tvbrowser-bin umlet varscan vassal vimPlugins.lens-vim vimPlugins.vim-grammarous visualvm vue vuze weka workcraft xmind xmloscopy yed youtrack yuicompressor zipkin zkfuse zookeeper_mt zxing

graalvm8 and jvmci8 fail with `Could not find a JDK >=1.8.0_141 and <1.9` and this is also the case on master, so no new breakage there.

---

### manual testing

Packages that I tested and that worked fine:

- jd-gui
- frostwire
- minecraft
- minecraft-server
- mindustry
- mindustry-server
- shattered-pixel-dungeon
- mxisd (via nixos/tests/mxisd.nix)
- netlogo
- plantuml
- spring (kinda, I got into the menu but could not get ingame, same happens on master so it should be fine)
- selenium-server
- umlet

**Packages that didn't work and work on master:**

- arduino: Crashes after splash screen, works with jdk14
- jitsi-videobridge (via nixos/tests/jitsi-meet.nix): Unrecognized VM option 'UseConcMarkSweepGC', see https://github.com/jitsi/jitsi-videobridge/issues/1547

Packages that didn't work but also didn't work with master either:

- tuxguitar: SIGSEGV in jre
- vuze: java.lang.UnsupportedClassVersionError (it's being compiled with jdk14/jdk15 but run with jre/jdk8)
- tvbrowser-bin: java.lang.ClassNotFoundException

---

### summary

The only packages I found that didn't work here but did work on master were arduino and jitsi-videobridge. There seems to be an update available for arduino so maybe that will fix it. I'm taking care of the GC flags in jitsi videobridge and opened a bug report upstream at https://github.com/jitsi/jitsi-videobridge/issues/1547.

A lot of the affected packages are duplicates, as in multiple derivations used for the same application, for example Kodi and its plugins make up 14 derivations.
