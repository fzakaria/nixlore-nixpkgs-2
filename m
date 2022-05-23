From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manual fails to build on master
Date: Mon, 23 May 2022 18:42:15 +0000
Message-ID: <174164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174164
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem introduced by @dasJ  in bfdfe12c788d7474b88e7a7790b88b1c0f8e01b5. FWIW I ran into this before as well attempting to add the 21.11 release notes in #140271 and have no clue what causes this.
```
manual-combined.xml:84672: element listitem: Relax-NG validity error : Did not expect element listitem there
 84668   <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-release-22.11" xml:base="../from_md/release-notes/rl-2211.section.xml">
 84669    <title>Release 22.11 (&#x201C;Raccoon&#x201D;, 2022.11/??)</title>
 84670    <itemizedlist spacing="compact">
 84671      <listitem>
 84672        <para>
 84673          Support is planned until the end of June 2023, handing over to
 84674          23.05.

manual-combined.xml:84669: element section: Relax-NG validity error : Did not expect element section there
 84665    This section lists the release notes for each stable version of NixOS and
 84666    current unstable revision.
 84667   </para>
 84668   <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-release-22.11" xml:base="../from_md/release-notes/rl-2211.section.xml">
 84669    <title>Release 22.11 (&#x201C;Raccoon&#x201D;, 2022.11/??)</title>
 84670    <itemizedlist spacing="compact">
 84671      <listitem>

manual-combined.xml:84669: element section: Relax-NG validity error : Element appendix has extra content: section
 84665    This section lists the release notes for each stable version of NixOS and
 84666    current unstable revision.
 84667   </para>
 84668   <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-release-22.11" xml:base="../from_md/release-notes/rl-2211.section.xml">
 84669    <title>Release 22.11 (&#x201C;Raccoon&#x201D;, 2022.11/??)</title>
 84670    <itemizedlist spacing="compact">
 84671      <listitem>

manual-combined.xml:3: element info: Relax-NG validity error : Element book has extra content: info
     1  <?xml version="1.0"?>
     2  <book xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="book-nixos-manual">
     3   <info>
     4    <title>NixOS Manual</title>
     5    <subtitle>Version 22.11
     6    </subtitle>
     7   </info>

manual-combined.xml fails to validate
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174164
