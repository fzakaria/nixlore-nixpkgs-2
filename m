From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapJavaJar: init
Date: Mon, 08 Aug 2022 08:54:29 +0000
Message-ID: <185147.c1207850198@nixpkgs.nixlore.dev>
In-Reply-To: <185147@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147#issuecomment-1207850198
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a plain shell function similar to `wrapProgram` that you can call in the package `postInstall` would be nice. Something like

```
postInstall = ''
  wrapJavaProgram \
    --jar $out/share/java/foo.jar
'';
```

Could support options such as `--java` for path to Java interpreter, `--output` to override the output path in `/bin`, etc.
