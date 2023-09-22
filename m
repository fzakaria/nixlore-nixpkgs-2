From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need help packaging a maven application that uses local resources in pom.xml
Date: Fri, 22 Sep 2023 16:58:39 +0000
Message-ID: <256728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256728
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am working on packaging an application (https://visicut.org) that uses maven. Here is my work-in-progress default.nix:

https://github.com/hzeller/nixpkgs/blob/20230921-visicut-wip/pkgs/applications/graphics/visicut/default.nix

... however maven fails to resolve some dependencies that are essentially local files. The pom file [refers various dependencies in a local directory](https://github.com/t-oster/VisiCut/blob/77efb7f4927ffec871254ced58e252479dd32435/pom.xml#L154-L203), e.g.
```
${project.basedir}/legacy/kabeja-0.4.jar
```
There is also a local dependency of a submodule containing the tightly coupled library LibLaserCut.

when building, maven fails while resolving the repositories:
```
Downloaded from central: .... <many of these>
# .. with notable warnings
[WARNING] The POM for org.kabeja:kabeja:jar:0.4 is missing, no dependency information available
[WARNING] The POM for org.kabeja:kabeja-svg:jar:0.4 is missing, no dependency information available
[WARNING] The POM for org.kabeja:kabeja-xslt:jar:0.4 is missing, no dependency information available
[WARNING] The POM for de.thomas-oster:liblasercut:jar:1.9-SNAPSHOT is missing, no dependency information available
Downloaded from central: .... <many of these>
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  3.557 s
[INFO] Finished at: 2023-09-22T16:33:57Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal on project visicut: Could not resolve dependencies for project de.thomas-oster:visicut:jar:1.9-SNAPSHOT: The following artifacts could not be resolved: org.kabeja:kabeja:jar:0.4 (absent), org.kabeja:kabeja-svg:jar:0.4 (absent), org.kabeja:kabeja-xslt:jar:0.4 (absent), de.thomas-oster:liblasercut:jar:1.9-SNAPSHOT (absent): Could not find artifact org.kabeja:kabeja:jar:0.4 in central (https://repo.maven.apache.org/maven2) -> [Help 1]
[ERROR] 
```
### Steps to reproduce
```
git clone --branch 20230921-visicut-wip https://github.com/hzeller/nixpkgs
cd nixpkgs
nix-build -A visicut
```
Since I don't know maven I suspect there might be some simple option(s) that I should set and don't know about.

Assigning cko@ as maintainer of `pkgs/development/tools/build-managers/apache-maven`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256728
