From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Tue, 23 Nov 2021 20:28:27 +0000
Message-ID: <143836.c977143270@nixpkgs.nixlore.dev>
In-Reply-To: <143836@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#issuecomment-977143270
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run nixpkgs#nixpkgs-review rev HEAD` on `x86_64-darwin`:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /Users/jkozlowski/.cache/nixpkgs-review/rev-f3988f4e42fe272a75c4aa8b4f14eb60f4a7cfb7/nixpkgs b5d11d62a3ee454acd8ce4cc7ad7040b3d9672fc
Preparing worktree (detached HEAD b5d11d62a3e)
Updating files: 100% (29002/29002), done.
HEAD is now at b5d11d62a3e python3Packages.qiskit: 0.32.0 -> 0.32.1
$ nix-env --option system x86_64-darwin -f /Users/jkozlowski/.cache/nixpkgs-review/rev-f3988f4e42fe272a75c4aa8b4f14eb60f4a7cfb7/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff f3988f4e42fe272a75c4aa8b4f14eb60f4a7cfb7
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-darwin -f /Users/jkozlowski/.cache/nixpkgs-review/rev-f3988f4e42fe272a75c4aa8b4f14eb60f4a7cfb7/nixpkgs -qaP --xml --out-path --show-trace --meta
```
5 packages added:
`openjdk11-bootstrap (init at 11.0.11) openjdk16-bootstrap (init at 16.0.1) openjdk8-bootstrap (init at 8.0.292) jdk11_headless (init at 11.0.11) jdk8_headless (init at 8.0.292)`

257 packages removed:

Details
```
alda (†1.5.0) ammonite (†2.4.1) ammonite (†2.4.1) android-backup-extractor (†20210909062443-4c55371) apache-flex-sdk (†4.16.1) apache-maven (†3.8.3) apache-storm (†2.2.0) apkleaks (†2.6.1) apksigcopier (†1.0.1) apksigner (†) apktool (†2.6.0) asciidoc-full-with-plugins (†9.1.0) asciidoctorj (†2.4.2) aspectj (†1.9.6) astrolabe-generator (†3.3) atlassian-cli (†9.6.0) avro-tools (†1.9.2) aws-mturk-clt (†1.3.0) axis2 (†1.7.9) basex (†9.6.3) bfg-repo-cleaner (†1.13.0) bftools (†6.3.0) bloop (†1.4.9) bonnmotion (†3.0.1) boot (†2.7.2) briss (†0.9) ccemux (†1.1.1) cfr (†0.151) checkstyle (†8.45.1) clooj (†0.4.4) closure-compiler (†20210808) confluent-platform (†5.3.0) coursier (†2.0.16) crowdin-cli (†3.7.1) dapl (†0.2.0+date=2021-10-16) davmail (†5.5.1) dbqn (†0.pre+date=2021-10-08) dcs-unstable (†2021-04-07) ditaa (†0.11.0) domination (†1.2.4) ec2-api-tools (†1.7.5.1) emem (†0.2.50) emscripten (†2.0.27) emscripten-json-c (†0.15) emscripten-libxml2 (†2.9.12) emscripten-xmlmirror-unstable (†2016-06-05) epubcheck (†4.2.6) ergo (†4.0.15) exhibitor (†1.5.6) fabric-installer (†0.7.4) fdroidserver (†2.0.3) flink (†1.14.0) flyway (†7.13.0) frostwire-desktop (†6.6.7-build-529) gama (†2.14) GeoIPJava (†1.2.5) global-platform-pro (†18.09.14) gogui (†1.4.9) google-java-format (†1.12.0) gpsprune (†20.4) gradle (†7.3) groove (†5.7.4) groovy (†3.0.7) hsqldb (†2.6.0) html5validator (†0.3.3) hxjava (†3.2.0) hydra-ant-logger (†2010.2) jadx (†1.2.0) jameica (†2.10.0-480) java-language-server (†0.2.38) jbake (†2.6.5) jbang (†0.82.1) jd-gui (†1.6.6) jdiskreport (†1.4.1) jedit (†5.2.0) jenkins (†2.303.1) jflex (†1.8.2) jing-trang (†20151127) jmeter (†5.4.1) JMusicBot (†0.3.4) jmx-prometheus-httpserver (†0.15.0) jruby (†9.2.19.0) jsvc (†1.2.4) jugglinglab (†) jython (†2.7.2b3) key (†2.6.3) keycloak (†15.0.2) kotlin (†1.6.0) kotlin-native (†1.6.0) ktlint (†0.43.0) LanguageTool (†5.5) leiningen (†2.9.7) librsb (†1.2.0.9) liquibase (†4.4.3) logisim (†2.7.1) logisim-evolution (†3.7.1) lombok (†1.18.20) lumo (†1.10.1) ma1sd (†2.4.0) macse (†2.03) mars-mips (†4.5) martyr (†0.3.9) metals (†0.10.9) micronaut (†1.3.7) minc-widgets (†2016-04-20) minecraft-server (†1.17.1) mkgmap (†4813) msgviewer (†1.9) octave (†6.4.0) octave (†6.4.0) octave (†6.4.0) octave (†6.4.0-bsltl-1.3.1) octave (†6.4.0-cgi-0.1.2) octave (†6.4.0-communications-1.2.3) octave (†6.4.0-control-3.3.1) octave (†6.4.0-data-smoothing-1.3.0) octave (†6.4.0-database-2.4.4) octave (†6.4.0-dataframe-1.2.0) octave (†6.4.0-dicom-0.4.0) octave (†6.4.0-divand-1.1.2) octave (†6.4.0-doctest-0.7.0) octave (†6.4.0-econometrics-1.1.2) octave (†6.4.0-fem-fenics-0.0.5) octave (†6.4.0-financial-0.5.3) octave (†6.4.0-fits-1.0.7) octave (†6.4.0-fpl-1.3.5) octave (†6.4.0-fuzzy-logic-toolkit-0.4.6) octave (†6.4.0-ga-0.10.2) octave (†6.4.0-general-2.1.1) octave (†6.4.0-generate_html-0.3.2) octave (†6.4.0-geometry-4.0.0) octave (†6.4.0-gsl-2.1.1) octave (†6.4.0-image-2.12.0) octave (†6.4.0-instrument-control-0.7.0) octave (†6.4.0-interval-3.2.0) octave (†6.4.0-io-2.6.3) octave (†6.4.0-level-set-2019-04-13) octave (†6.4.0-linear-algebra-2.2.3) octave (†6.4.0-lssa-0.1.4) octave (†6.4.0-ltfat-2.3.1) octave (†6.4.0-mapping-1.4.1) octave (†6.4.0-matgeom-1.2.3) octave (†6.4.0-miscellaneous-1.3.0) octave (†6.4.0-mvn-1.1.0) octave (†6.4.0-nan-3.6.0) octave (†6.4.0-ncarray-1.0.4) octave (†6.4.0-netcdf-1.0.14) octave (†6.4.0-nurbs-1.4.3) octave (†6.4.0-ocl-1.1.1) octave (†6.4.0-octclip-2.0.1) octave (†6.4.0-octproj-2.0.1) octave (†6.4.0-optics-0.1.4) octave (†6.4.0-optim-1.6.1) octave (†6.4.0-optiminterp-0.3.6) octave (†6.4.0-parallel-4.0.1) octave (†6.4.0-quaternion-2.4.0) octave (†6.4.0-queueing-1.2.7) octave (†6.4.0-signal-1.4.1) octave (†6.4.0-sockets-1.2.1) octave (†6.4.0-sparsersb-1.0.9) octave (†6.4.0-splines-1.3.4) octave (†6.4.0-statistics-1.4.2) octave (†6.4.0-stk-2.6.1) octave (†6.4.0-strings-1.2.0) octave (†6.4.0-struct-1.0.17) octave (†6.4.0-symbolic-2.9.0) octave (†6.4.0-tisean-0.2.3) octave (†6.4.0-tsa-4.6.3) octave (†6.4.0-vibes-0.2.0) octave (†6.4.0-video-2.0.0) octave (†6.4.0-vrml-1.0.13) octave (†6.4.0-windows-1.6.1) octave (†6.4.0-zeromq-1.5.3) opa (†4310) openapi-generator-cli (†5.2.1) openapi-generator-cli (†6.0.0-2021-01-18) openfire (†3_6_3) opengrok (†1.0) optifine (†1.16.5_HD_U_G8) papermc (†1.17.1r97) pdftk (†3.2.1) perl5.32.1-Net-ZooKeeper (†0.42pre) perl5.34.0-awstats (†7.8) perl5.34.0-Net-ZooKeeper (†0.42pre) picard-tools (†2.26.4) picoLisp (†20.6) plantuml (†1.2021.12) plantuml-server (†1.2021.12) plm (†2.9.3) polylith (†0.2.12-alpha) procyon (†0.6-prerelease) python3.8-hydra (†1.1.1) python3.8-omegaconf (†2.1.1) python3.8-pytm (†1.2.0) python3.8-skein (†0.8.1) python3.8-sphinxcontrib-plantuml (†0.22) python3.9-hydra (†1.1.1) python3.9-omegaconf (†2.1.1) python3.9-pytm (†1.2.0) python3.9-skein (†0.8.1) python3.9-sphinxcontrib-plantuml (†0.22) quantomatic (†0.7) rascal (†0.6.2) riemann (†0.3.6) saxon (†6.5.3) saxon-he (†9.9.0.1) saxonb (†8.8) saxonb (†9.1.0.8) sbt (†1.5.5) sbt (†1.5.5) sbt-extras (†2021-10-21) scalafix (†0.9.0) scalafmt (†3.0.8) scenic-view (†11.0.2) schemaspy (†6.1.0) selendroid-standalone (†0.17.0) selenium-server-standalone (†3.141.59) seyren (†1.5.0) shattered-pixel-dungeon (†1.0.0) snpeff (†4.3t) solr (†8.6.3) sonar-scanner-cli (†4.5.0.2216) sourcetrail (†2020.2.43) splitter (†643) spring-boot-cli (†2.3.2) sshoogr (†0.9.26) subgit (†3.3.11) subsonic (†6.1.6) sumo (†1.9.2) swagger-codegen (†2.4.19) swagger-codegen (†3.0.29) swingsane (†0.2) tabula (†1.2.1) tabula-java (†1.0.5) tessera (†0.10.2) tomcat-connectors (†1.2.48) tomcat-native (†1.2.31) umlet (†14.3.0) varscan (†2.4.4) VASSAL (†3.5.8) vimplugin-lens.vim (†2021-05-30) vimplugin-vim-grammarous (†2020-11-30) visualvm (†2.1) vscode-extension-redhat-java (†0.76.0) vscode-extension-valentjn-vscode-ltex (†13.0.0) weka (†3.9.2) welkin (†1.1) xmlbeans (†5.0.2-20211014) xmloscopy (†0.1.3) yEd (†3.21.1) yuicompressor (†2.4.8) zgrviewer (†0.9.0) zipkin-server (†1.28.1) zlib (†1.2.11) zookeeper_mt (†3.6.3) zulu16.30.15-ca-jdk (†16.0.1) zulu16.30.15-ca-jdk (†16.0.1-minimal-jre)
```
```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/jkozlowski/.cache/nixpkgs-review/rev-f3988f4e42fe272a75c4aa8b4f14eb60f4a7cfb7/build.nix
5 packages built:
jdk11_headless jdk8_headless openjdk11-bootstrap openjdk16-bootstrap openjdk8-bootstrap

error: build log of '/nix/store/6ixrc2y06hck2d65hhswdq0knmq6yah7-zulu11.48.21-ca-jdk-11.0.11.drv' is not available
```
IMO this shouldn't be merged in the current state, as it breaks just too many packages on Darwin (e.g. coursier, sbt).
