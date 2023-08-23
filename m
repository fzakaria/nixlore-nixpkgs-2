From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdf2docx init
Date: Wed, 23 Aug 2023 13:03:33 +0000
Message-ID: <250929.c1689926510@nixpkgs.nixlore.dev>
In-Reply-To: <250929@nixpkgs.nixlore.dev>
References: <250929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250929#issuecomment-1689926510
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting upstream. In the meantime, you can add imagemagick as nativeBuildInputs and something like
```
postInstall = ''
   convert $out/path/icon.ico $out/path/icon.xbm
'';
```
and patch the code to look for the right extension.
