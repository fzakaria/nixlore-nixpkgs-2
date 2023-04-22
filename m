From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metabase: Cannot run program "java": error=2, No such file or directory
Date: Sat, 22 Apr 2023 16:56:28 +0000
Message-ID: <227651.c1518704758@nixpkgs.nixlore.dev>
In-Reply-To: <227651@nixpkgs.nixlore.dev>
References: <227651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227651#issuecomment-1518704758
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this can be mitigated by adding the JDK into the service path. After migration it appears that this can be removed again.

```nix
	systemd.services.metabase.path = [pkgs.jdk11];
```

It also appears that this ends up downloading code to do the migration. Ideally that could would be downloaded at build time and included in the package.
