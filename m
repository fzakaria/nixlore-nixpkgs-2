From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] graalvm-ce: 22.3.1 -> 21.0.0
Date: Sat, 20 Jul 2024 16:23:52 +0000
Message-ID: <257433.c2241198155@nixpkgs.nixlore.dev>
In-Reply-To: <257433@nixpkgs.nixlore.dev>
References: <257433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257433#issuecomment-2241198155
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada Sorry for the pinging on an old PR, but I don't know if this was supposed to be an issue...
> 
> This PR removed specific versions of graalvm (`graalvm17-ce` for example) and it says that "upstream dropped support to different JDK versions for each GraalVM release". However, this does not seem to be the case. The release calendar (https://www.graalvm.org/release-calendar/) for instance states that graalvm17 and graalvm21 will be updated at least until 2026 and the download page (https://www.graalvm.org/downloads/) lets you download the JDK 17, 21 and 22 versions. Did I misunderstand this?
> 
> I'm also asking about this, because I am trying to package `pkl` (#286658), we recently managed to fix the gradle build. However, this package also supports a native build using graalvm, that is much faster. However, it depends specifically on graalvm17. Because of the removal of graalvm17 I am not being able to build the native image through nixpkgs. Assuming I did not misunderstand anything, would it be possible to readd the still supported past graalvm versions? (currenty jdk 17 and 21)

Yes, you misunderstood this. Oracle GraalVM is still supported for LTS versions, but GraalVM Community Edition is only supported in one major JVM version. You can take a look at the link you sent that shows a table comparing Oracle vs Community Edition versions.

Also, AFAIK we can't distribute binaries built with Oracle GraalVM, since the license is proprietary. We can still add them as proprietary, but the resulting binaries will not be built in Hydra.

BTW, I have zero interest in adding support for Oracle GraalVM, but if someone wants to do so it is fine, I can review it.
