From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] generated xml
Date: Wed, 20 Oct 2021 02:06:24 +0000
Message-ID: <142282.patch.cce54509c2e8@nixpkgs.nixlore.dev>
In-Reply-To: <142282@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282/commits/cce54509c2e8312876b1602d265d4ced7708a0eb
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.xml                                |   1 -
 doc/using/systemd.chapter.md                  |  67 ----------
 .../systemd-additional-resources.section.xml  |  13 ++
 ...ystemd-environment-and-secrets.section.xml |  61 ++++++++++
 .../systemd-handling-dependencies.section.xml |  99 +++++++++++++++
 .../systemd-state-management.section.xml      |  54 +++++++++
 .../from_md/development/systemd.chapter.xml   | 114 ++++++++++++++++++
 7 files changed, 341 insertions(+), 68 deletions(-)
 delete mode 100644 doc/using/systemd.chapter.md
 create mode 100644 nixos/doc/manual/from_md/development/systemd-additional-resources.section.xml
 create mode 100644 nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml
 create mode 100644 nixos/doc/manual/from_md/development/systemd-handling-dependencies.section.xml
 create mode 100644 nixos/doc/manual/from_md/development/systemd-state-management.section.xml
 create mode 100644 nixos/doc/manual/from_md/development/systemd.chapter.xml

diff --git a/doc/manual.xml b/doc/manual.xml
index 19bb52851795..b43021d85ca5 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -11,7 +11,6 @@
   <xi:include href="using/configuration.chapter.xml" />
   <xi:include href="using/overlays.chapter.xml" />
   <xi:include href="using/overrides.chapter.xml" />
-  <xi:include href="using/systemd.chapter.xml" />
   <xi:include href="functions.xml" />
  </part>
  <part>
diff --git a/doc/using/systemd.chapter.md b/doc/using/systemd.chapter.md
deleted file mode 100644
index 166259f35e64..000000000000
--- a/doc/using/systemd.chapter.md
+++ /dev/null
@@ -1,67 +0,0 @@
-# Systemd  {#chap-systemd}
-
-From the [project's webpage](https://systemd.io/)
-```
-systemd is a suite of basic building blocks for a Linux system. It provides a system and service manager that runs as PID 1 and starts the rest of the system.
-
-systemd provides aggressive parallelization capabilities, uses socket and D-Bus activation for starting services, offers on-demand starting of daemons, keeps track of processes using Linux control groups, maintains mount and automount points, and implements an elaborate transactional dependency-based service control logic. systemd supports SysV and LSB init scripts and works as a replacement for sysvinit.
-
-Other parts include a logging daemon, utilities to control basic system configuration like the hostname, date, locale, maintain a list of logged-in users and running containers and virtual machines, system accounts, runtime directories and settings, and daemons to manage simple network configuration, network time synchronization, log forwarding, and name resolution.
-```
-
-Index
-
-- usage in modules
-  - Starting a service
-    [ref](https://man.archlinux.org/man/systemd.service.5.en)
-  - Handling dependencies
-    Talk about `requires` `wants` `after` `partOf` and the likes
-    [ref](https://man.archlinux.org/man/systemd.unit.5#%5BUNIT%5D_SECTION_OPTIONS)
-  - Environment
-    Talk about `environment` how to use it and not passing secrets
-    [ref](https://man.archlinux.org/man/systemd.exec.5.en#ENVIRONMENT)
-  - Managing state
-    Talk about StateDir RunDir WorkingDir and when to use each
-  - Initialisation of state and dependents (e.g. database)
-    Talk about adding a systemd service to handle database initialisation
-  - Database management
-    Talk about connection via a unix socket for more performance and reduced secret management
-  - Managing secrets
-    Talk about LoadCredential and how to use it
-    [ref](https://man.archlinux.org/man/systemd.exec.5.en#CREDENTIALS)
-  - Security and principle of least privilege
-    Talk about `DynamicUser` and user management
-    [ref](https://man.archlinux.org/man/systemd.exec.5.en#USER/GROUP_IDENTITY)
-  - Template units
-    Show an example and explain why you would use them
-  - Advanced topics
-    - Capabilities
-    [ref](https://man.archlinux.org/man/systemd.exec.5.en#CAPABILITIES)
-    - Socket activation for zero downtime deploys
-
-- cli usage
-- Additional resources
-
-## cli usage {#sec-systemd-cli-usage}
-
-This section aims to list most commonly used systemd commands when using NixOS. See the [Additonal resources section](#sec-systemd-additional-resources) for more information.
-
-- list all running services `systemctl`
-- list install unit files `systemctl list-unit-files`
-- see the status of a service `systemctl status example.service`
-
-[systemctl man page](https://man.archlinux.org/man/systemctl.1.en)
-
-Journalctl is the main program to view logs for services
-
-- view logs of failed services `journalctl -xeu`
-- view logs of a particular failed service `journalctl -xeu example.service`
-
-[journalctl man page](https://man.archlinux.org/man/journalctl.1.en)
-
-## Additional resources {#sec-systemd-additional-resources}
-
-[Systemd official website](https://systemd.io/)
-[Wikipedia](https://en.wikipedia.org/wiki/Systemd)
-[Debian](https://wiki.debian.org/systemd)
-[Systemd announcement from Lennart Poettering (one of the 2 original developpers of systemd)](http://0pointer.de/blog/projects/systemd.html)
diff --git a/nixos/doc/manual/from_md/development/systemd-additional-resources.section.xml b/nixos/doc/manual/from_md/development/systemd-additional-resources.section.xml
new file mode 100644
index 000000000000..5c870c1115ba
--- /dev/null
+++ b/nixos/doc/manual/from_md/development/systemd-additional-resources.section.xml
@@ -0,0 +1,13 @@
+<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-systemd-additional-resources">
+  <title>Additional resources</title>
+  <para>
+    <link xlink:href="https://systemd.io/">Systemd official
+    website</link>
+    <link xlink:href="https://en.wikipedia.org/wiki/Systemd">Wikipedia</link>
+    <link xlink:href="https://wiki.archlinux.org/title/Systemd">Archlinux
+    Wiki</link>
+    <link xlink:href="http://0pointer.de/blog/projects/systemd.html">Systemd
+    announcement from Lennart Poettering (one of the 2 original
+    developpers of systemd)</link>
+  </para>
+</section>
diff --git a/nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml b/nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml
new file mode 100644
index 000000000000..776d053edd3c
--- /dev/null
+++ b/nixos/doc/manual/from_md/development/systemd-environment-and-secrets.section.xml
@@ -0,0 +1,61 @@
+<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-systemd-environment-and-secrets">
+  <title>Environment and secret maangement</title>
+  <para>
+    The <literal>environment</literal> attribute is used to pass
+    environment variables to the systemd service.
+  </para>
+  <programlisting>
+environment = {
+  MY_ENV_VAR = &quot;Something blue&quot;;
+}
+</programlisting>
+  <para>
+    A file can be passed as well with
+    <literal>environmentFile</literal>. If both are passed,
+    <literal>environmentFile</literal> takes precedence over
+    <literal>environment</literal>
+  </para>
+  <para>
+    Environment variables should not contain secret data. The main
+    reason being that environment variables are accessible to
+    unpriviledged users. See
+    <link xlink:href="https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment=">systemd
+    doc</link> for a more detailed explanation.
+  </para>
+  <section>
+    <title>Secret management</title>
+    <para>
+      To pass secret data to a systemd service, systemd has the
+      <literal>LoadCredential</literal> mechanism. By passing a file
+      path to systemd, it will make sure that the file is available to
+      the process under a specific path. The load credential attribute
+      takes an id a colon and a file path let’s have a look at an
+      <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L182">example</link>
+    </para>
+    <programlisting>
+LoadCredential = &quot;jwt_secret:${cfg.jwtSecretPath}&quot;;
+</programlisting>
+    <para>
+      Inside your application, the jwt secret will be available under
+      <literal>$CREDENTIALS_DIRECTORY/jwt_secret</literal> environment
+      variable.
+    </para>
+    <para>
+      Note that this requires your application to read secrets from a
+      file.
+    </para>
+    <para>
+      If your service can only read secrets through environment
+      variables, the best alternative is to ask the end user to pass an
+      <literal>environmentFile</literal> containing the secrets.
+    </para>
+    <para>
+      If your service reads secrets from a configuration file, you can
+      use the <literal>script</literal> attribute of your systemd
+      service to populate that file with the secrets before starting the
+      service.
+      <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L172">example
+      in nixpkgs</link>
+    </para>
+  </section>
+</section>
diff --git a/nixos/doc/manual/from_md/development/systemd-handling-dependencies.section.xml b/nixos/doc/manual/from_md/development/systemd-handling-dependencies.section.xml
new file mode 100644
index 000000000000..8df40a4218a8
--- /dev/null
+++ b/nixos/doc/manual/from_md/development/systemd-handling-dependencies.section.xml
@@ -0,0 +1,99 @@
+<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-systemd-handling-dependencies">
+  <title>Handling dependencies</title>
+  <para>
+    When a systemd service A depends on another service B. There are 3
+    choices to make wants vs requires vs bindsTo:
+  </para>
+  <itemizedlist spacing="compact">
+    <listitem>
+      <para>
+        use <literal>wants = [ &quot;B&quot; ];</literal>, if service A
+        can start even if B fails. Systemd will try to start B but will
+        start A even in case of a failure of B.
+      </para>
+    </listitem>
+    <listitem>
+      <para>
+        use <literal>requires = [ &quot;B&quot; ];</literal>, if service
+        A will not start without B. Systemd will try to start B and will
+        not start A in case B fails.
+      </para>
+    </listitem>
+    <listitem>
+      <para>
+        use <literal>bindsTo = [ &quot;B&quot; ];</literal>, if service
+        A should be shutdown in case of a failure of B.
+      </para>
+    </listitem>
+  </itemizedlist>
+  <para>
+    After:
+  </para>
+  <itemizedlist spacing="compact">
+    <listitem>
+      <para>
+        use <literal>after = [ &quot;B&quot; ];</literal>, if service A
+        needs B to active before it is started. Note that with this
+        setting, if you shutdown B, A will be shut down first.
+      </para>
+    </listitem>
+  </itemizedlist>
+  <para>
+    PartOf:
+  </para>
+  <itemizedlist spacing="compact">
+    <listitem>
+      <para>
+        use <literal>partOf = [ &quot;B&quot; ];</literal>, if service A
+        needs to re-started when service B is.
+      </para>
+    </listitem>
+  </itemizedlist>
+  <para>
+    Note that <literal>wants,requires,bindsTo</literal> are orthogonal
+    to <literal>after</literal>. The most common occurence in nixpkgs is
+    <literal>requires</literal> and <literal>after</literal>.
+  </para>
+  <section xml:id="sec-systemd-handling-dependencies-examples">
+    <title>Examples</title>
+    <itemizedlist spacing="compact">
+      <listitem>
+        <para>
+          Web-app dependency on a database. If the web-app cannot start
+          without the database, use <literal>requires</literal> and
+          <literal>after</literal>. If you would rather have it operate
+          even without a database use <literal>wants</literal> and
+          <literal>after</literal>.
+          <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L169">example
+          in nixpkgs</link>
+        </para>
+      </listitem>
+      <listitem>
+        <para>
+          Database migration and setup script for a web-app. It is
+          common to make a service for database setup and migration.
+          This service should be <literal>partOf</literal> the webapp
+          service as everytime the webapp is restarted, this service
+          should be restarted as well.
+          <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L214">example
+          in nixpkgs</link>
+        </para>
+      </listitem>
+      <listitem>
+        <para>
+          A web-app has two separate services, a UI and a server. The ui
+          <literal>requires</literal> <literal>after</literal> the
+          server.
+          <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L205">example
+          in nixpkgs</link>
+        </para>
+      </listitem>
+    </itemizedlist>
+    <para>
+      Note there are many other settings, for a complete reference and
+      more detailed explanations, see the
+      <link xlink:href="https://man.archlinux.org/man/systemd.unit.5#%5BUNIT%5D_SECTION_OPTIONS">systemd
+      manual section</link>
+    </para>
+  </section>
+</section>
diff --git a/nixos/doc/manual/from_md/development/systemd-state-management.section.xml b/nixos/doc/manual/from_md/development/systemd-state-management.section.xml
new file mode 100644
index 000000000000..311cce6553c1
--- /dev/null
+++ b/nixos/doc/manual/from_md/development/systemd-state-management.section.xml
@@ -0,0 +1,54 @@
+<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-systemd-state-management">
+  <title>State management</title>
+  <para>
+    State refers to files and directories for config or running a
+    service. A special section is dedicated at the end regarding
+    databases.
+  </para>
+  <para>
+    TODO: section on RuntimeDir, StateDir, WorkingDir
+  </para>
+  <section>
+    <title>Database management</title>
+    <para>
+      Most databases have 2 modes of connection, over TCP or over Unix
+      socket. Connecting over a unix socket can provide 2 advantages
+    </para>
+    <itemizedlist spacing="compact">
+      <listitem>
+        <para>
+          30% performance improvement as packets don’t need to be
+          encoder over TCP
+        </para>
+      </listitem>
+      <listitem>
+        <para>
+          The default authentication mode postgres on unix sockets is
+          just with the user name. This will remove the need to manage
+          the password secret
+        </para>
+      </listitem>
+    </itemizedlist>
+    <para>
+      Therefore the default for database connection for services is
+      recommended to be with a unix socket. For postgres for example,
+      the <literal>host</literal> needs to start with a
+      <literal>/</literal>.
+      <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L98">nixpkgs-example</link>
+    </para>
+  </section>
+  <section>
+    <title>Database initialisation</title>
+    <para>
+      To initialise a database that a service depends on, it’s customary
+      to create another systemd service that will be
+      <literal>partOf</literal> your main service. The initialisation
+      service should be run by the database superuser so as not to
+      require sudo. Typically it will involve creating the database and
+      the user. There will be a step to see if the database is already
+      created. That check is best implemented by going throug the
+      created tables and exiting if the table already exists.
+      <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L220">nixpkgs-example</link>
+    </para>
+  </section>
+</section>
diff --git a/nixos/doc/manual/from_md/development/systemd.chapter.xml b/nixos/doc/manual/from_md/development/systemd.chapter.xml
new file mode 100644
index 000000000000..68b8e9cd485f
--- /dev/null
+++ b/nixos/doc/manual/from_md/development/systemd.chapter.xml
@@ -0,0 +1,114 @@
+<chapter xmlns="http://docbook.org/ns/docbook"  xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" xml:id="sec-systemd">
+  <title>Systemd</title>
+  <para>
+    Systemd is a building block of most nixos modules.
+  </para>
+  <para>
+    From the <link xlink:href="https://systemd.io/">project’s
+    webpage</link>
+  </para>
+  <programlisting>
+systemd is a suite of basic building blocks for a Linux system. It provides a system and service manager that runs as PID 1 and starts the rest of the system.
+
+systemd provides aggressive parallelization capabilities, uses socket and D-Bus activation for starting services, offers on-demand starting of daemons, keeps track of processes using Linux control groups, maintains mount and automount points, and implements an elaborate transactional dependency-based service control logic. systemd supports SysV and LSB init scripts and works as a replacement for sysvinit.
+
+Other parts include a logging daemon, utilities to control basic system configuration like the hostname, date, locale, maintain a list of logged-in users and running containers and virtual machines, system accounts, runtime directories and settings, and daemons to manage simple network configuration, network time synchronization, log forwarding, and name resolution.
+</programlisting>
+  <para>
+    This chapter aims at describing the most commonly used features of
+    systemd in nixos.
+  </para>
+  <para>
+    Index
+  </para>
+  <itemizedlist spacing="compact">
+    <listitem>
+      <para>
+        usage in modules
+      </para>
+      <itemizedlist spacing="compact">
+        <listitem>
+          <para>
+            Starting a service
+            <link xlink:href="https://man.archlinux.org/man/systemd.service.5.en">ref</link>
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Handling dependencies Talk about <literal>requires</literal>
+            <literal>wants</literal> <literal>after</literal>
+            <literal>partOf</literal> and the likes
+            <link xlink:href="https://man.archlinux.org/man/systemd.unit.5#%5BUNIT%5D_SECTION_OPTIONS">ref</link>
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Environment Talk about <literal>environment</literal> how to
+            use it and not passing secrets
+            <link xlink:href="https://man.archlinux.org/man/systemd.exec.5.en#ENVIRONMENT">ref</link>
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Managing state Talk about StateDir RunDir WorkingDir and
+            when to use each
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Initialisation of state and dependents (e.g. database) Talk
+            about adding a systemd service to handle database
+            initialisation
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Database management Talk about connection via a unix socket
+            for more performance and reduced secret management
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Managing secrets Talk about LoadCredential and how to use it
+            <link xlink:href="https://man.archlinux.org/man/systemd.exec.5.en#CREDENTIALS">ref</link>
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Security and principle of least privilege Talk about
+            <literal>DynamicUser</literal> and user management
+            <link xlink:href="https://man.archlinux.org/man/systemd.exec.5.en#USER/GROUP_IDENTITY">ref</link>
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Template units Show an example and explain why you would use
+            them
+          </para>
+        </listitem>
+        <listitem>
+          <para>
+            Advanced topics
+          </para>
+          <itemizedlist spacing="compact">
+            <listitem>
+              <para>
+                Capabilities
+                <link xlink:href="https://man.archlinux.org/man/systemd.exec.5.en#CAPABILITIES">ref</link>
+              </para>
+            </listitem>
+            <listitem>
+              <para>
+                Socket activation for zero downtime deploys
+              </para>
+            </listitem>
+          </itemizedlist>
+        </listitem>
+      </itemizedlist>
+    </listitem>
+  </itemizedlist>
+  <xi:include href="systemd-handling-dependencies.section.xml" />
+  <xi:include href="systemd-state-management.section.xml" />
+  <xi:include href="systemd-environment-and-secrets.section.xml" />
+  <xi:include href="systemd-additional-resources.section.xml" />
+</chapter>
