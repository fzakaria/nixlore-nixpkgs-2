From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxdomain: init at 1.0.1
Date: Tue, 27 Oct 2020 07:14:19 +0000
Message-ID: <101669.c717039458@nixpkgs.nixlore.dev>
In-Reply-To: <101669@nixpkgs.nixlore.dev>
References: <101669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101669#issuecomment-717039458
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'm rather confused what's going on here: if upstream would configure executables properly[1], those should've been installed automatically into `$out/bin`.

[1] by setting `console_scripts` in `setup()` like this:
``` python
setup(
  entry_points={
    'console_scripts': [
      'executable = module.__main__:main'
    ]
  }
)
```
