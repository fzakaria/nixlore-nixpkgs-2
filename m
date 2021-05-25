From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/releases: Do not tag the release
Date: Tue, 25 May 2021 10:22:40 +0000
Message-ID: <124364.patch.663eac821c1f@nixpkgs.nixlore.dev>
In-Reply-To: <124364@nixpkgs.nixlore.dev>
References: <124364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124364/commits/663eac821c1f5d79acf0fbbb7d465ba56bb2f863
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen a customer use the release tag as a pinned version
and the same can happen in flake input urls or similar input
configs, like `niv --branch`.
This results in a out of date version of the _all_ system
packages, putting users at risk of security vulnerabilities
and other issues that are addressed during the lifetime of a
Nixpkgs/NixOS release.

So clearly the tag poses a risk, but does it have a benefit?
I don't think so. It does not name the branch-off point, so we
don't need it for git operations. It does not represent the
best or canonical version of the release either, as further
fixes always occur after the release date. If it were the case,
we'd tag all channel updates, but we don't, so for the same
reasons, we should not tag the release.
---
 nixos/doc/manual/development/releases.xml | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
index cd68a428a6fb..760e17750190 100755
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -189,15 +189,6 @@ echo -n "20.03" > .version
       Update <literal>rl-1909.xml</literal> with the release date.
      </para>
     </listitem>
-    <listitem>
-     <para>
-      Tag the final release
-     </para>
-<programlisting>
-git tag --annotate --message="Release 19.09" 19.09
-git push upstream 19.09
-</programlisting>
-    </listitem>
     <listitem>
      <para>
       Update <link xlink:href="https://github.com/NixOS/nixos-homepage">nixos-homepage</link> for the release.
