From: "ifropc" <ifropc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: add JCEF support
Date: Wed, 21 Dec 2022 00:54:51 +0000
Message-ID: <196738.c1360616259@nixpkgs.nixlore.dev>
In-Reply-To: <196738@nixpkgs.nixlore.dev>
References: <196738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196738#issuecomment-1360616259
X-GitHub-Login: ifropc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GenericNerdyUsername sorry for the late response, for some reason I didn't received a notification on my mail.
I had the same issue with 4c5a2e44561f4991d568d7bb7dc68d56a73a5d6c version. The one from unstable works just fine. 6f0a18633d59a73c90d29446e1f85e4f1a233e86 also works just fine.
Very strange error. Tried to clean caches, didn't really help. I got the log from the unsuccessful run if you are curious: https://paste.apache.org/u6jua
ClassCastException is what causes this behavior is my guess.
The last IllegalStateException can be ignored, it happens when I close IDE.

FYI: could be related to https://youtrack.jetbrains.com/issue/IDEA-304608/Background-tasks-get-stuck-with-custom-Boot-Java-Runtime : build is 222 and jbr is (my guess) 223

  Result of about section
4c5a2e44561f4991d568d7bb7dc68d56a73a5d6c:
```
IntelliJ IDEA 2022.2.3 (Community Edition)
Build #IC-222.4345.14, built on October 4, 2022
Runtime version: 17.0.5+8-nixos amd64
VM: OpenJDK 64-Bit Server VM by JetBrains s.r.o.
Linux 6.0.11
GC: G1 Young Generation, G1 Old Generation
Memory: 2048M
Cores: 20
Non-Bundled Plugins:
    wu.seal.tool.jsontokotlin (3.7.4)
    org.jetbrains.kotlin (222-1.7.21-release-272-IJ4167.29)
    com.facebook.ktfmt_idea_plugin (1.1.0.42)
    IdeaVIM (1.11.1)
    com.godwin.kdocer (1.6)

Kotlin: 222-1.7.21-release-272-IJ4167.29
Current Desktop: sway
```
And unstable:
```
IntelliJ IDEA 2022.2.3 (Community Edition)
Build #IC-222.4345.14, built on October 4, 2022
Runtime version: 17.0.5+8-nixos amd64
VM: OpenJDK 64-Bit Server VM by N/A
Linux 6.0.11
GC: G1 Young Generation, G1 Old Generation
Memory: 2048M
Cores: 20
Non-Bundled Plugins:
    wu.seal.tool.jsontokotlin (3.7.4)
    org.jetbrains.kotlin (222-1.7.21-release-272-IJ4167.29)
    com.facebook.ktfmt_idea_plugin (1.1.0.42)
    IdeaVIM (1.11.1)
    com.godwin.kdocer (1.6)

Kotlin: 222-1.7.21-release-272-IJ4167.29
Current Desktop: sway
```
