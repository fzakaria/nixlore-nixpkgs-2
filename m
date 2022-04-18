From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains JDK does not support JCEF
Date: Mon, 18 Apr 2022 11:45:41 +0000
Message-ID: <160468.c1101338098@nixpkgs.nixlore.dev>
In-Reply-To: <160468@nixpkgs.nixlore.dev>
References: <160468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1101338098
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems we should build `cef` (https://bitbucket.org/chromiumembedded/cef/wiki/MasterBuildQuickStart) first.
Then build `java-cef`, the JetBrains fork (https://github.com/JetBrains/jcef/blob/8be3c18cfeab739f6b7fca53ea19ccfa87047d63/cmake/DownloadCEF.cmake).
Last, we opt-in JCEF in JetBrains JDK build process, and got the JB JDK with JCEF, which can rendered Markdown doc.

Given the complexity of the process, I recommend make a new pkgs `jetbrains-jdk-bin`,
or only use JB JDK with JCEF binary in JetBrains products only, it seems JB IDE contains FHS Env already.
