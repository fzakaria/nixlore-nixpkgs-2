From: "mbr" <mbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups-kyodialog3: cannot be built as source is no longoer available.
Date: Sun, 22 Nov 2020 21:37:51 +0000
Message-ID: <104623.c731851147@nixpkgs.nixlore.dev>
In-Reply-To: <104623@nixpkgs.nixlore.dev>
References: <104623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104623#issuecomment-731851147
X-GitHub-Login: mbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was slightly wrong because I don't understand how `nix hash-file` is supposed to work; it is the same file. The following works for me:

```
  src = fetchzip {
    url =
      "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/Kyocera_Linux_PPD_Ver_8_1601_tar_gz.download.gz#Kyocera_Linux_PPD_Ver_8_1601.tar.gz";
    sha256 = "11znnlkfssakml7w80gxlz1k59f3nvhph91fkzzadnm9i7a8yjal";
  };
```

I had to add the URL fragment to get `fetchzip` to extract the file though.
