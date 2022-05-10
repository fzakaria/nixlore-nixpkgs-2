From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE writes "Duplicate cpuset controllers detected." to stdout in a FHSUserEnv
Date: Tue, 10 May 2022 15:54:29 +0000
Message-ID: <163164.c1122582269@nixpkgs.nixlore.dev>
In-Reply-To: <163164@nixpkgs.nixlore.dev>
References: <163164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163164#issuecomment-1122582269
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The open upstream bug about this is https://bugs.openjdk.java.net/browse/JDK-8272121

Apparently it was intentionally done as per https://bugs.openjdk.java.net/browse/JDK-8153723

Unfortunately it seems `-Xlog` appenders are additive, so with `-Xlog:all=warning:file=warnings.txt` the warnings go to *both* stderr *and* warnings.txt.

With `java -Xlog:disable -Xlog:all=warning:file=warnings.txt -Xlog:all=error:file=errors.txt` warnings and errors go (only) to the respective files

With `java -Xlog:disable -Xlog:all=warning:stderr -Xlog:all=error:stderr`, however, the errors seem lost entirely?? That seems like a bug to me.

All this is easy to test with `java -Xloggc:gc.log -version`, which shows the version on stdout, and the warning about `-Xloggc:gc.log` being deprecated whereever you have configured errors to go.
