From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagutil: fix build
Date: Sat, 06 Nov 2021 14:39:56 +0000
Message-ID: <144765.c962461230@nixpkgs.nixlore.dev>
In-Reply-To: <144765@nixpkgs.nixlore.dev>
References: <144765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144765#issuecomment-962461230
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adjusting the compiler flags should help to make the build pass:

```bash
  prePatch = ''
    substituteInPlace CMakeLists.txt \
      --replace "-o aslr" ""
  '';
```
