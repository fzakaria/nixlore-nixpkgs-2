From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode missing libGLESv2.so, gpu accel disabled
Date: Thu, 10 Aug 2023 22:27:22 +0000
Message-ID: <248200.c1674005417@nixpkgs.nixlore.dev>
In-Reply-To: <248200@nixpkgs.nixlore.dev>
References: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200#issuecomment-1674005417
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try:
```
postInstall = ''
  patchelf --add-needed ${lib.getLib libglvnd}/lib/libGLESv2.so.2 $out/lib/vscode/code
'';
```
