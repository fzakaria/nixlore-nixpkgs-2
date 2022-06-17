From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains JDK does not support JCEF
Date: Fri, 17 Jun 2022 14:37:03 +0000
Message-ID: <160468.c1158936293@nixpkgs.nixlore.dev>
In-Reply-To: <160468@nixpkgs.nixlore.dev>
References: <160468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1158936293
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VergeDX I recently got a problem similar to https://github.com/NixOS/nixpkgs/issues/50344, where the cursor theme and size in my Xresources wasn't respected any longer. In addition to JBR getting `libXcursor` patchelfed in, it must be in intellij-idea's `LD_LIBRARY_PATH`.
 I've updated my intellij-idea derivation in https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1044677552 accordingly.
Additionally, I've had the chance to try out JBR11 builds, and they seem to work as well (with the derivation I gave above). To start intellij-idea with jbr 11, you could/should remove all the `--add-opens`, and you can't use ZGC but must use another gc (e.g. `-XX:+UseG1GC` or `-XX:+UnlockExperimentalVMOptions -XX:+UseShenandoahGC`, optionally adding the recommended `-XX:-UseBiasedLocking -XX:+DisableExplicitGC` and `-XX:ShenandoahGCMode=iu` if you are feeling adventurous 🙂 )

Did you progress in your project packaging JBR from sources?
