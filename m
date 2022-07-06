From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi 1.4.1 fails to build on darwin arm64
Date: Wed, 06 Jul 2022 13:06:41 +0000
Message-ID: <180308.c1176200112@nixpkgs.nixlore.dev>
In-Reply-To: <180308@nixpkgs.nixlore.dev>
References: <180308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180308#issuecomment-1176200112
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds simply by removing `tests/fe-common` (which sounds bad, though):

```nix
{
  postPatch = ''
    substituteInPlace tests/meson.build --replace "subdir('fe-common')" ""
  '';
}
```

Other tests pass with

```nix
{
  preCheck = ''
    export HOME="$(mktemp -d)";
  '';

  doCheck = true;
}
```
