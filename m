From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anystyle-cli: Init at 1.3.10
Date: Mon, 04 Jan 2021 08:17:04 +0000
Message-ID: <96186.c753828695@nixpkgs.nixlore.dev>
In-Reply-To: <96186@nixpkgs.nixlore.dev>
References: <96186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96186#issuecomment-753828695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for packaging this @SCOTT-HAMILTON! Only comment is that I needed `poppler_utils` additionally to get this to work. Not sure if that should also be a dep. Otherwise looks good.

@SCOTT-HAMILTON then it might be a good idea to wrap the executable like this:

```nix
  preFixup = ''
    wrapProgram --prefix PATH ${poppler_utils}/bin $out/bin/anystyle
  '';
```

Or similarly.
