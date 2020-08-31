From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Mon, 31 Aug 2020 18:42:09 +0000
Message-ID: <96638.c683958682@nixpkgs.nixlore.dev>
In-Reply-To: <96638@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#issuecomment-683958682
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, i forgot to respond

`JAVA_HOME` currently will only be exposed to the builder.

For it to  appear in a nix-shell, you would need to do:
```
mkShell {
  inputsFrom = [ python3Packages.databricks-connect ];
}
```
however, inputsFrom has other implications, it's easier to just add jdk like you did above
