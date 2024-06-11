From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Tue, 11 Jun 2024 23:32:46 +0000
Message-ID: <258143.c2161773197@nixpkgs.nixlore.dev>
In-Reply-To: <258143@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#issuecomment-2161773197
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to build this with qt6 but I get some errors that I've only managed to fix by adding

```
prePatch = ''
  substituteInPlace CMakeLists.txt --replace 'SET(QT_VER 5' 'SET(QT_VER 6'
  '';
```

Is there a better way to do it?
