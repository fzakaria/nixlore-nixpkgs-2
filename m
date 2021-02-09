From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Tue, 09 Feb 2021 05:26:21 +0000
Message-ID: <111975.c775674937@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-775674937
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The execlog parser is a Java tool, packaged as a jar. The file you copied is just the startup script which tries to run `java -jar parser.jar`.

You need to copy the jar too and perhaps the script needs to be patched so that it can locate it properly. (Note: the script cannot be renamed since it will look for similarly named `.runfiles` and its `.jar` file in the same directory it resides in)

Looking into this a bit more, you probably want to build target `src/tools/execlog:parser_deploy.jar` which is going to be a fat jar. Then package this jar and the wrapper script together, make a new wrapper script which calls the parser script with the `--singlejar` flag which you can put into `out/bin`.
