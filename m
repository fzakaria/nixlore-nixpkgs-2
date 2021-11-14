From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuned: init at 2.16.0
Date: Sun, 14 Nov 2021 16:06:23 +0000
Message-ID: <145949.patch.03996ec7dd2e@nixpkgs.nixlore.dev>
In-Reply-To: <145949@nixpkgs.nixlore.dev>
References: <145949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145949/commits/03996ec7dd2e717b14354d71ab3d1e121241ce04
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tuned/default.nix  | 101 +++++++++++++++++++++++++++++
 pkgs/tools/misc/tuned/setup.py     |  10 +++
 pkgs/top-level/python-packages.nix |   2 +
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/tools/misc/tuned/default.nix
 create mode 100644 pkgs/tools/misc/tuned/setup.py

diff --git a/pkgs/tools/misc/tuned/default.nix b/pkgs/tools/misc/tuned/default.nix
new file mode 100644
index 000000000000..0b6d977eb073
--- /dev/null
+++ b/pkgs/tools/misc/tuned/default.nix
@@ -0,0 +1,101 @@
+{ lib
+, python
+, fetchFromGitHub
+, installShellFiles
+, pyudev
+, python-linux-procfs
+, pyperf
+, pygobject3
+, configobj
+, dbus-python
+, gtk3
+, wrapGAppsHook
+, ethtool
+, gawk
+, hdparm
+}:
+python.pkgs.buildPythonApplication rec{
+  pname = "tuned";
+  version = "2.16.0";
+  src = fetchFromGitHub {
+    owner = "redhat-performance";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-v4U4GtTJnINmd390T0H1Bh4v7uw+SYWHpOdnML9lE3I=";
+  };
+
+  outputs = [ "out" "man" ]; #TODO:separate GUI output
+
+  propagatedBuildInputs = [
+    gawk
+    hdparm
+    ethtool
+    dbus-python
+    pyudev
+    python-linux-procfs
+    pyperf
+    pygobject3
+    configobj
+    gtk3
+    wrapGAppsHook
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  binNames = [ "tuned" "tuned-adm" "powertop2tuned" ];
+  libexecNames = [ "defirqaffinity.py" "pmqos-static.py" ]; #TODO: tuned-gui
+  postPatch = ''
+    cp ${./setup.py} setup.py
+    scripts='${builtins.toJSON
+      ((map (e: "bin/${e}") binNames)
+      ++ (map (e: "libexec/${e}") libexecNames))}' \
+      substituteAllInPlace setup.py
+    cp experiments/powertop2tuned.py .
+    for i in $binNames
+    do
+      install -D $i.py bin/$i
+      chmod a+x bin/$i
+    done
+  '';
+
+  postInstall = ''
+    installShellCompletion tuned-adm.bash
+    installManPage man/*
+
+    install -Dt $out/lib/systemd/system tuned.service
+    sed -i "s:/usr/sbin:$out/bin:g" $out/lib/systemd/system/tuned.service
+    install -Dt $out/lib/tmpfiles.d tuned.tmpfiles
+    install -Dt $out/share/polkit-1/actions com.redhat.tuned.policy
+    install -Dt $out/share/icons/hicolor/scalable/apps icons/tuned.svg
+    install -D dbus.conf $out/share/dbus-1/system.d/tuned.conf
+    install -D modules.conf $out/etc/modprobe.d/tuned.conf
+
+    mkdir -p $out/libexec/tuned
+    for i in $libexecNames
+    do
+      mv $out/bin/$i $out/libexec/tuned
+    done
+
+    etcTuned=$out/etc/tuned
+    install -Dt $etcTuned bootcmdline
+
+    libTuned=$out/lib/tuned
+    mv profiles $libTuned
+    mv $libTuned/{realtime/realtime,realtime-virtual-guest/realtime-virtual-guest,realtime-virtual-host/realtime-virtual-host,cpu-partitioning/cpu-partitioning}-variables.conf $etcTuned
+    install -D recommend.conf $libTuned/recommend.d/50-tuned.conf
+
+    #RHEL renamed pyperf to python-perf
+    ln -s ${pyperf}/${python.sitePackages}/pyperf $out/${python.sitePackages}/perf
+  '';
+
+  doCheck = false; # cannot import gimport.GTK
+
+  meta = with lib; {
+    description = " Tuning Profile Delivery Mechanism for Linux ";
+    homepage = "https://tuned-project.org/";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.pasqui23 ];
+    platforms = platforms.linux;
+  };
+
+}
diff --git a/pkgs/tools/misc/tuned/setup.py b/pkgs/tools/misc/tuned/setup.py
new file mode 100644
index 000000000000..1eee7e42202c
--- /dev/null
+++ b/pkgs/tools/misc/tuned/setup.py
@@ -0,0 +1,10 @@
+import setuptools
+
+setuptools.setup(
+    name="@pname@",
+    version="@version@",
+    package_dir={"": "."},
+    packages=setuptools.find_packages(where="."),
+    python_requires=">=3.6",
+    scripts=@scripts@
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0778987c85d0..560c94c9804a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9408,6 +9408,8 @@ in {
   ttp = callPackage ../development/python-modules/ttp { };
 
   tubes = callPackage ../development/python-modules/tubes { };
+  
+  tuned = callPackage ../tools/misc/tuned/default.nix { };
 
   tunigo = callPackage ../development/python-modules/tunigo { };
 
