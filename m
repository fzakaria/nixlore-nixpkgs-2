From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: expose mkExtension
Date: Tue, 29 Jun 2021 11:14:27 +0000
Message-ID: <128521.c870504291@nixpkgs.nixlore.dev>
In-Reply-To: <128521@nixpkgs.nixlore.dev>
References: <128521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128521#issuecomment-870504291
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu sounds good. Do you have an example in mind? I think we package all the included extensions, so a nice "clean" example doesn't come to mind. This is my intended use case:
```
mysql = lib.mkIf (lib.versionOlder prev.php.version "7.0") (prev.mkExtension {
  name = "mysql";
  internalDeps = [ prev.php.extensions.mysqlnd ];
  configureFlags = [ "--with-mysql" "--with-mysql-sock=/run/mysqld/mysqld.sock" ];
});
```
