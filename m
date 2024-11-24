From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Sun, 24 Nov 2024 13:09:31 +0000
Message-ID: <218878.c2495990831@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2495990831
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had to set the listening interface of collabora to loopback because it picked the wrong interface on my server by default:

```
  services.collabora-online = {
    enable = true;
    settings = {
      net.listen = "loopback";
    };
  };
```

Maybe that would also make for a good default setting?

I'm currently trying to find out why printing is not working. I figured out at least that `Error Area:Io Class:Write Code:16` means [ERRCODE_IO_CANTWRITE](https://opengrok.libreoffice.org/xref/core/include/comphelper/errcode.hxx?r=bd1d2321&fi=ERRCODE_IO_CANTWRITE#ERRCODE_IO_CANTWRITE).
