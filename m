From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome.zenity: relax meta.platforms
Date: Fri, 09 Dec 2022 09:28:28 +0000
Message-ID: <205247.c1344065171@nixpkgs.nixlore.dev>
In-Reply-To: <205247@nixpkgs.nixlore.dev>
References: <205247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205247#issuecomment-1344065171
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Metal-related errors on Darwin can be solved by building against OpenGL. A patch would be, for example,

```
  postPatch = ''
    substituteInPlace dependencies/nanogui/CMakeLists.txt \
      --replace 'set(NANOGUI_BACKEND_DEFAULT "Metal")' 'set(NANOGUI_BACKEND_DEFAULT "OpenGL")'
  '';
```
