From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Fri, 12 Mar 2021 16:02:02 +0000
Message-ID: <111975.c797584819@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-797584819
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just add the `--singlejar` argument to the wrapper:
```
makeWrapper $out/bin/parser $out/bin/execlog --set JAVABIN '${openjdk}/bin/java' --set JAVA_RUNFILES $out/share/parser.runfiles --add-flags '--singlejar'
```
and I would not put those files into `out/bin`, but into `out/share` and just put the wrapper script into `bin`.

A further complication seems to be that the `parser` script wants the runfiles and these are local to the system. Does it run if you simply use `java -jar parser_deploy.jar` with a log file?
