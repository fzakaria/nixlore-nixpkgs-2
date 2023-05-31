From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] build-support/gradle: init
Date: Wed, 31 May 2023 16:38:44 +0000
Message-ID: <235058.c1570562006@nixpkgs.nixlore.dev>
In-Reply-To: <235058@nixpkgs.nixlore.dev>
References: <235058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235058#issuecomment-1570562006
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm already patching SNAPSHOT versions, so that's fine

Do you mean this line? `sed -i '/dependencies/,/^}/s/:-SNAPSHOT"/latest.integration/g' *.gradle **/*.gradle` But latest.integration is not SNAPSHOT and it may break the package. Not sure if this is the reason you marked jabref as broken... I'm not sure because the SNAPSHOT version is still in the lockfile, e.g. `com.github.JabRef:afterburner.fx:testmoduleinfo-SNAPSHOT=compile,compileClasspath,default,jmhCompileClasspath,jmhRuntimeClasspath,runtimeClasspath,testCompileClasspath,testRuntimeClasspath`. If you take a look at the [build.gradle file](https://github.com/JabRef/jabref/blob/424ff1c7cac2db2cc8d4321253bf6614cd4984b3/build.gradle#LL167C6-L167C6) you'll find that your patch does not work because there is no `:-SNAPSHOT"` at all. Even if there is, I don't know why you dropped the `:` here. Maybe the script should be `s/:[^:]*-SNAPSHOT/:latest.integration/g` but as I said this is not a proper solution as it may break the build. This is the difference between gradle and other package manager: it's awful and the lockfile doesn't always work.
