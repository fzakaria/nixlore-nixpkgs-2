From: "shania-g" <shania-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 22.2.2 -> 23.1.4
Date: Thu, 02 May 2024 10:10:37 +0000
Message-ID: <249293.c2090089313@nixpkgs.nixlore.dev>
In-Reply-To: <249293@nixpkgs.nixlore.dev>
References: <249293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249293#issuecomment-2090089313
X-GitHub-Login: shania-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I tried to get it to build, but failed unfortunately. You can see the error log and the new derivation below, with maven `-Xe` flags passed as parameters.

Unfortunately I do not know much about Maven / Java in general, so I do not know how to tackle this. If anyone does, please let me know or fix it on your own.

I am also not sure if I fetched the `mvnHash` correctly, got it by downloading the `.tar.gz` from GitHub releases and doing `nix-prefetch` on the `pom.xml`.

Derivation:
```nix
{ lib
, stdenv
, copyDesktopItems
, fetchFromGitHub
, makeDesktopItem
, makeWrapper
, fontconfig
, freetype
, glib
, gtk3
, jdk17
, libX11
, libXrender
, libXtst
, zlib
, maven
, webkitgtk
, glib-networking
}:

let
  mavenJdk17 = maven.override {
    jdk = jdk17;
  };
in
mavenJdk17.buildMavenPackage rec {
  pname = "dbeaver";
  # updated to newest version
  version = "24.0.3"; # When updating also update mvnHash

  src = fetchFromGitHub {
    owner = "dbeaver";
    repo = "dbeaver";
    rev = version;
    # updated to newest hash
    hash = "sha256-xBQana8tLaRFC06pqe3AXxrz4/DHfkKfxHEeVZssw/8=";
  };

  # updated to newest mvnHash
  mvnHash = "sha256-bmwLtvbsSX0dgjL+Rw6f1qiggh1l2pUbXUzyiBk3t4s=";
  ## passing -Xe for debug logs and full stack trace
  mvnParameters = "-Xe,-P desktop,all-platforms";

  nativeBuildInputs = [
    copyDesktopItems
    makeWrapper
  ];

  buildInputs = [
    fontconfig
    freetype
    glib
    gtk3
    jdk17
    libX11
    libXrender
    libXtst
    zlib
  ] ++ lib.optionals stdenv.isLinux [
    webkitgtk
    glib-networking
  ];

  desktopItems = [
    (makeDesktopItem {
      name = "dbeaver";
      exec = "dbeaver";
      icon = "dbeaver";
      desktopName = "dbeaver";
      comment = "SQL Integrated Development Environment";
      genericName = "SQL Integrated Development Environment";
      categories = [ "Development" ];
    })
  ];

  installPhase =
    let
      productTargetPath = "product/community/target/products/org.jkiss.dbeaver.core.product";

      platformMap = {
        aarch64-darwin = "aarch64";
        aarch64-linux = "aarch64";
        x86_64-darwin = "x86_64";
        x86_64-linux = "x86_64";
      };

      systemPlatform = platformMap.${stdenv.hostPlatform.system} or (throw "dbeaver not supported on ${stdenv.hostPlatform.system}");
    in
    if stdenv.isDarwin then ''
      runHook preInstall

      mkdir -p $out/Applications $out/bin
      cp -r ${productTargetPath}/macosx/cocoa/${systemPlatform}/DBeaver.app $out/Applications

      sed -i "/^-vm/d; /bin\/java/d" $out/Applications/DBeaver.app/Contents/Eclipse/dbeaver.ini

      ln -s $out/Applications/DBeaver.app/Contents/MacOS/dbeaver $out/bin/dbeaver

      wrapProgram $out/Applications/DBeaver.app/Contents/MacOS/dbeaver \
        --prefix JAVA_HOME : ${jdk17.home} \
        --prefix PATH : ${jdk17}/bin

      runHook postInstall
    '' else ''
      runHook preInstall

      mkdir -p $out/
      cp -r ${productTargetPath}/linux/gtk/${systemPlatform}/dbeaver $out/dbeaver

      # Patch binaries.
      interpreter=$(cat $NIX_CC/nix-support/dynamic-linker)
      patchelf --set-interpreter $interpreter $out/dbeaver/dbeaver

      makeWrapper $out/dbeaver/dbeaver $out/bin/dbeaver \
        --prefix PATH : ${jdk17}/bin \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ glib gtk3 libXtst webkitgtk glib-networking ])} \
        --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules" \
        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"

      mkdir -p $out/share/pixmaps
      ln -s $out/dbeaver/icon.xpm $out/share/pixmaps/dbeaver.xpm

      runHook postInstall
    '';

  meta = with lib; {
    homepage = "https://dbeaver.io/";
    description = "Universal SQL Client for developers, DBA and analysts. Supports MySQL, PostgreSQL, MariaDB, SQLite, and more";
    longDescription = ''
      Free multi-platform database tool for developers, SQL programmers, database
      administrators and analysts. Supports all popular databases: MySQL,
      PostgreSQL, MariaDB, SQLite, Oracle, DB2, SQL Server, Sybase, MS Access,
      Teradata, Firebird, Derby, etc.
    '';
    sourceProvenance = with sourceTypes; [
      fromSource
      binaryBytecode # dependencies from maven
    ];
    license = licenses.asl20;
    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
    maintainers = with maintainers; [ jojosch mkg20001 ];
    mainProgram = "dbeaver";
  };
}
```
Error when executing `nix build .#dbeaver`:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/a1hfawlvc10h148bx6xck9ywmsbf1cvc-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
[1mApache Maven 3.9.6 (bc0240f3c744dd6b6ec2920b3cd08dcc295161ae)[m
Maven home: /nix/store/x4ddgl2zv4d421iwvizd1xx986i2z6ib-apache-maven-3.9.6/maven
Java version: 17.0.7, vendor: N/A, runtime: /nix/store/n7ckcm50qcfnb4m81y8xl0vhzcbnaidg-openjdk-17.0.7+7/lib/openjdk
Default locale: en_US, platform encoding: ANSI_X3.4-1968
OS name: "linux", version: "6.8.7", arch: "amd64", family: "unix"
[[1;36mDEBUG[m] Created new class realm maven.api
[[1;36mDEBUG[m] Importing foreign packages into class realm maven.api
[[1;36mDEBUG[m]   Imported: javax.annotation.* < plexus.core
[[1;36mDEBUG[m]   Imported: javax.annotation.security.* < plexus.core
[[1;36mDEBUG[m]   Imported: javax.inject.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.artifact < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.classrealm < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.cli < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.configuration < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.exception < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.execution < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.execution.scope < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.graph < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.lifecycle < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.model < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.monitor < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.plugin < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.profiles < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.project < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.reporting < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.repository < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.rtinfo < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.settings < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.toolchain < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.usability < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.authentication < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.authorization < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.events < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.observers < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.proxy < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.repository < plexus.core
[[1;36mDEBUG[m]   Imported: org.apache.maven.wagon.resource < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.classworlds < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.classworlds < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.component < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.configuration < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.container < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.context < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.lifecycle < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.logging < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.personality < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.util.xml.Xpp3Dom < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.util.xml.pull.XmlPullParser < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.util.xml.pull.XmlPullParserException < plexus.core
[[1;36mDEBUG[m]   Imported: org.codehaus.plexus.util.xml.pull.XmlSerializer < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.artifact < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.collection < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.deployment < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.graph < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.impl < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.installation < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.internal.impl < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.metadata < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.repository < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.resolution < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.spi < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.transfer < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.util < plexus.core
[[1;36mDEBUG[m]   Imported: org.eclipse.aether.version < plexus.core
[[1;36mDEBUG[m]   Imported: org.fusesource.jansi.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.slf4j.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.slf4j.event.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.slf4j.helpers.* < plexus.core
[[1;36mDEBUG[m]   Imported: org.slf4j.spi.* < plexus.core
[[1;36mDEBUG[m] Populating class realm maven.api
[[1;36mDEBUG[m] Created adapter factory; available factories [file-lock, rwlock-local, semaphore-local, noop]; available name mappers [discriminating, file-gav, file-hgav, file-static, gav, static]
[[1;34mINFO[m] Error stacktraces are turned on.
[[1;36mDEBUG[m] Message scheme: color
[[1;36mDEBUG[m] Message styles: [1;36mdebug[m [1;34minfo[m [1;33mwarning[m [1;31merror[m [1;32msuccess[m [1;31mfailure[m [1mstrong[m [32mmojo[m [36mproject[m
[[1;36mDEBUG[m] Reading global settings from /nix/store/x4ddgl2zv4d421iwvizd1xx986i2z6ib-apache-maven-3.9.6/maven/conf/settings.xml
[[1;36mDEBUG[m] Reading user settings from /build/.m2/settings.xml
[[1;36mDEBUG[m] Reading global toolchains from /nix/store/x4ddgl2zv4d421iwvizd1xx986i2z6ib-apache-maven-3.9.6/maven/conf/toolchains.xml
[[1;36mDEBUG[m] Reading user toolchains from /build/.m2/toolchains.xml
[[1;36mDEBUG[m] Using local repository at /nix/store/58hgdw829qxsvricc9lznhgmkp9h8xmd-dbeaver-24.0.3-maven-deps/.m2
[[1;36mDEBUG[m] Using manager EnhancedLocalRepositoryManager with priority 10.0 for /nix/store/58hgdw829qxsvricc9lznhgmkp9h8xmd-dbeaver-24.0.3-maven-deps/.m2
[[1;34mINFO[m] Scanning for projects...
[[1;36mDEBUG[m] Creating adapter using nameMapper 'gav' and factory 'rwlock-local'
[[1;36mDEBUG[m] Could not find metadata com.dbeaver.common:com.dbeaver.common.main:2.2.0-SNAPSHOT/maven-metadata.xml in local (/nix/store/58hgdw829qxsvricc9lznhgmkp9h8xmd-dbeaver-24.0.3-maven-deps/.m2)
[[1;36mDEBUG[m] Could not find metadata com.dbeaver.common:com.dbeaver.common.main:2.2.0-SNAPSHOT/maven-metadata.xml in local (/nix/store/58hgdw829qxsvricc9lznhgmkp9h8xmd-dbeaver-24.0.3-maven-deps/.m2)
[[1;36mDEBUG[m] Writing tracking file '/nix/store/58hgdw829qxsvricc9lznhgmkp9h8xmd-dbeaver-24.0.3-maven-deps/.m2/com/dbeaver/common/com.dbeaver.common.main/2.2.0-SNAPSHOT/resolver-status.properties'
[[1;33mWARNING[m] Could not transfer metadata com.dbeaver.common:com.dbeaver.common.main:2.2.0-SNAPSHOT/maven-metadata.xml from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory
[1;31morg.eclipse.aether.transfer.MetadataTransferException[m: [1;31mCould not transfer metadata com.dbeaver.common:com.dbeaver.common.main:2.2.0-SNAPSHOT/maven-metadata.xml from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory[m
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver$ResolveTask.run ([1mDefaultMetadataResolver.java:572[m)
    [1mat[m org.eclipse.aether.util.concurrency.RunnableErrorForwarder.lambda$wrap$0 ([1mRunnableErrorForwarder.java:66[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolve ([1mDefaultMetadataResolver.java:352[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolveMetadata ([1mDefaultMetadataResolver.java:180[m)
    [1mat[m org.apache.maven.repository.internal.DefaultVersionResolver.resolveVersion ([1mDefaultVersionResolver.java:199[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:332[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryConnectorException: [1;31mCannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory[m
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:180[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver$ResolveTask.run ([1mDefaultMetadataResolver.java:555[m)
    [1mat[m org.eclipse.aether.util.concurrency.RunnableErrorForwarder.lambda$wrap$0 ([1mRunnableErrorForwarder.java:66[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolve ([1mDefaultMetadataResolver.java:352[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolveMetadata ([1mDefaultMetadataResolver.java:180[m)
    [1mat[m org.apache.maven.repository.internal.DefaultVersionResolver.resolveVersion ([1mDefaultVersionResolver.java:199[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:332[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryConnectorException: [1;31mCannot access ${local-p2-repo.url} with type p2 using the available layout factories: Maven2RepositoryLayoutFactory[m
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnector.<init> ([1mBasicRepositoryConnector.java:125[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnectorFactory.newInstance ([1mBasicRepositoryConnectorFactory.java:172[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:122[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver$ResolveTask.run ([1mDefaultMetadataResolver.java:555[m)
    [1mat[m org.eclipse.aether.util.concurrency.RunnableErrorForwarder.lambda$wrap$0 ([1mRunnableErrorForwarder.java:66[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolve ([1mDefaultMetadataResolver.java:352[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolveMetadata ([1mDefaultMetadataResolver.java:180[m)
    [1mat[m org.apache.maven.repository.internal.DefaultVersionResolver.resolveVersion ([1mDefaultVersionResolver.java:199[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:332[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryLayoutException: [1;31mCannot access ${local-p2-repo.url} with type p2 using the available layout factories: Maven2RepositoryLayoutFactory[m
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryLayoutProvider.newRepositoryLayout ([1mDefaultRepositoryLayoutProvider.java:116[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnector.<init> ([1mBasicRepositoryConnector.java:123[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnectorFactory.newInstance ([1mBasicRepositoryConnectorFactory.java:172[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:122[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver$ResolveTask.run ([1mDefaultMetadataResolver.java:555[m)
    [1mat[m org.eclipse.aether.util.concurrency.RunnableErrorForwarder.lambda$wrap$0 ([1mRunnableErrorForwarder.java:66[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolve ([1mDefaultMetadataResolver.java:352[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolveMetadata ([1mDefaultMetadataResolver.java:180[m)
    [1mat[m org.apache.maven.repository.internal.DefaultVersionResolver.resolveVersion ([1mDefaultVersionResolver.java:199[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:332[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryLayoutException: [1;31mUnsupported repository layout p2[m
    [1mat[m org.eclipse.aether.internal.impl.Maven2RepositoryLayoutFactory.newInstance ([1mMaven2RepositoryLayoutFactory.java:102[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryLayoutProvider.newRepositoryLayout ([1mDefaultRepositoryLayoutProvider.java:94[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnector.<init> ([1mBasicRepositoryConnector.java:123[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnectorFactory.newInstance ([1mBasicRepositoryConnectorFactory.java:172[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:122[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver$ResolveTask.run ([1mDefaultMetadataResolver.java:555[m)
    [1mat[m org.eclipse.aether.util.concurrency.RunnableErrorForwarder.lambda$wrap$0 ([1mRunnableErrorForwarder.java:66[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolve ([1mDefaultMetadataResolver.java:352[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultMetadataResolver.resolveMetadata ([1mDefaultMetadataResolver.java:180[m)
    [1mat[m org.apache.maven.repository.internal.DefaultVersionResolver.resolveVersion ([1mDefaultVersionResolver.java:199[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:332[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[[1;36mDEBUG[m] Resolving artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from [local-contrib (${local-p2-repo.url}, p2, releases+snapshots), central (https://repo.maven.apache.org/maven2, default, releases)]
[[1;36mDEBUG[m] Resolving artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from [local-contrib (${local-p2-repo.url}, p2, releases+snapshots), central (https://repo.maven.apache.org/maven2, default, releases)]
[[1;36mDEBUG[m] Writing tracking file '/nix/store/58hgdw829qxsvricc9lznhgmkp9h8xmd-dbeaver-24.0.3-maven-deps/.m2/com/dbeaver/common/com.dbeaver.common.main/2.2.0-SNAPSHOT/com.dbeaver.common.main-2.2.0-SNAPSHOT.pom.lastUpdated'
[[1;31mERROR[m] [ERROR] Some problems were encountered while processing the POMs:
[FATAL] Non-resolvable parent POM for org.jkiss.dbeaver:dbeaver:1.0.0-SNAPSHOT: The following artifacts could not be resolved: com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT (absent): Could not transfer artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory and 'parent.relativePath' points at wrong local POM @ line 7, column 13
 @ 
[[1;31mERROR[m] The build could not read 1 project -> [1m[Help 1][m
[1;31morg.apache.maven.project.ProjectBuildingException[m: [1;31mSome problems were encountered while processing the POMs:
[FATAL] Non-resolvable parent POM for org.jkiss.dbeaver:dbeaver:1.0.0-SNAPSHOT: The following artifacts could not be resolved: com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT (absent): Could not transfer artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory and 'parent.relativePath' points at wrong local POM @ line 7, column 13
[m
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:389[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[[1;31mERROR[m]   
[[1;31mERROR[m]   The project org.jkiss.dbeaver:dbeaver:1.0.0-SNAPSHOT (/build/source/pom.xml) has 1 error
[[1;31mERROR[m]     Non-resolvable parent POM for org.jkiss.dbeaver:dbeaver:1.0.0-SNAPSHOT: The following artifacts could not be resolved: com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT (absent): Could not transfer artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory and 'parent.relativePath' points at wrong local POM @ line 7, column 13: Cannot access ${local-p2-repo.url} with type p2 using the available layout factories: Maven2RepositoryLayoutFactory: Unsupported repository layout p2 -> [1m[Help 2][m
[1;31morg.apache.maven.model.resolution.UnresolvableModelException[m: [1;31mThe following artifacts could not be resolved: com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT (absent): Could not transfer artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory[m
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:174[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.resolution.ArtifactResolutionException: [1;31mThe following artifacts could not be resolved: com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT (absent): Could not transfer artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory[m
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:473[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.ArtifactTransferException: [1;31mCould not transfer artifact com.dbeaver.common:com.dbeaver.common.main:pom:2.2.0-SNAPSHOT from/to local-contrib (${local-p2-repo.url}): Cannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory[m
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.performDownloads ([1mDefaultArtifactResolver.java:541[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:449[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryConnectorException: [1;31mCannot access ${local-p2-repo.url} with type p2 using the available connector factories: BasicRepositoryConnectorFactory[m
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:180[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.performDownloads ([1mDefaultArtifactResolver.java:536[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:449[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryConnectorException: [1;31mCannot access ${local-p2-repo.url} with type p2 using the available layout factories: Maven2RepositoryLayoutFactory[m
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnector.<init> ([1mBasicRepositoryConnector.java:125[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnectorFactory.newInstance ([1mBasicRepositoryConnectorFactory.java:172[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:122[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.performDownloads ([1mDefaultArtifactResolver.java:536[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:449[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryLayoutException: [1;31mCannot access ${local-p2-repo.url} with type p2 using the available layout factories: Maven2RepositoryLayoutFactory[m
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryLayoutProvider.newRepositoryLayout ([1mDefaultRepositoryLayoutProvider.java:116[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnector.<init> ([1mBasicRepositoryConnector.java:123[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnectorFactory.newInstance ([1mBasicRepositoryConnectorFactory.java:172[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:122[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.performDownloads ([1mDefaultArtifactResolver.java:536[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:449[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[1mCaused by[m: org.eclipse.aether.transfer.NoRepositoryLayoutException: [1;31mUnsupported repository layout p2[m
    [1mat[m org.eclipse.aether.internal.impl.Maven2RepositoryLayoutFactory.newInstance ([1mMaven2RepositoryLayoutFactory.java:102[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryLayoutProvider.newRepositoryLayout ([1mDefaultRepositoryLayoutProvider.java:94[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnector.<init> ([1mBasicRepositoryConnector.java:123[m)
    [1mat[m org.eclipse.aether.connector.basic.BasicRepositoryConnectorFactory.newInstance ([1mBasicRepositoryConnectorFactory.java:172[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositoryConnectorProvider.newRepositoryConnector ([1mDefaultRepositoryConnectorProvider.java:122[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.performDownloads ([1mDefaultArtifactResolver.java:536[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolve ([1mDefaultArtifactResolver.java:449[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifacts ([1mDefaultArtifactResolver.java:261[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultArtifactResolver.resolveArtifact ([1mDefaultArtifactResolver.java:243[m)
    [1mat[m org.eclipse.aether.internal.impl.DefaultRepositorySystem.resolveArtifact ([1mDefaultRepositorySystem.java:278[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:172[m)
    [1mat[m org.apache.maven.project.ProjectModelResolver.resolveModel ([1mProjectModelResolver.java:218[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParentExternally ([1mDefaultModelBuilder.java:1009[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.readParent ([1mDefaultModelBuilder.java:801[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:327[m)
    [1mat[m org.apache.maven.model.building.DefaultModelBuilder.build ([1mDefaultModelBuilder.java:243[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:447[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:410[m)
    [1mat[m org.apache.maven.project.DefaultProjectBuilder.build ([1mDefaultProjectBuilder.java:367[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.collectProjects ([1mDefaultGraphBuilder.java:349[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.getProjectsForMavenReactor ([1mDefaultGraphBuilder.java:340[m)
    [1mat[m org.apache.maven.graph.DefaultGraphBuilder.build ([1mDefaultGraphBuilder.java:76[m)
    [1mat[m org.apache.maven.DefaultMaven.buildGraph ([1mDefaultMaven.java:448[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:197[m)
    [1mat[m org.apache.maven.DefaultMaven.doExecute ([1mDefaultMaven.java:173[m)
    [1mat[m org.apache.maven.DefaultMaven.execute ([1mDefaultMaven.java:101[m)
    [1mat[m org.apache.maven.cli.MavenCli.execute ([1mMavenCli.java:906[m)
    [1mat[m org.apache.maven.cli.MavenCli.doMain ([1mMavenCli.java:283[m)
    [1mat[m org.apache.maven.cli.MavenCli.main ([1mMavenCli.java:206[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke0 ([1mNative Method[m)
    [1mat[m jdk.internal.reflect.NativeMethodAccessorImpl.invoke ([1mNativeMethodAccessorImpl.java:77[m)
    [1mat[m jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke ([1mDelegatingMethodAccessorImpl.java:43[m)
    [1mat[m java.lang.reflect.Method.invoke ([1mMethod.java:568[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced ([1mLauncher.java:283[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.launch ([1mLauncher.java:226[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode ([1mLauncher.java:407[m)
    [1mat[m org.codehaus.plexus.classworlds.launcher.Launcher.main ([1mLauncher.java:348[m)
[[1;31mERROR[m] 
[[1;31mERROR[m] 
[[1;31mERROR[m] For more information about the errors and possible solutions, please read the following articles:
[[1;31mERROR[m] [1m[Help 1][m http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException
[[1;31mERROR[m] [1m[Help 2][m http://cwiki.apache.org/confluence/display/MAVEN/UnresolvableModelException
[[1;36mDEBUG[m] Shutting down adapter factory; available factories [file-lock, rwlock-local, semaphore-local, noop]; available name mappers [discriminating, file-gav, file-hgav, file-static, gav, static]
[[1;36mDEBUG[m] Shutting down 'file-lock' factory
[[1;36mDEBUG[m] Shutting down 'rwlock-local' factory
[[1;36mDEBUG[m] Shutting down 'semaphore-local' factory
[[1;36mDEBUG[m] Shutting down 'noop' factory
[0m[0m
```
@jojosch @mkg20001
