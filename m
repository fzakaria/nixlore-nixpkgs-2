From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove isMachO helper function
Date: Thu, 16 Sep 2021 23:17:10 +0000
Message-ID: <138186.c921326221@nixpkgs.nixlore.dev>
In-Reply-To: <138186@nixpkgs.nixlore.dev>
References: <138186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138186#issuecomment-921326221
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this help at all

It does not:

```
x()
{
echo -n $'\xfe\xed\xfa\xcf'
echo -n $'\xfe'$'\xed'$'\xfa'$'\xcf'
}

$ $(declare -F)
x ()
{
    echo -n '����';
    echo -n '�''�''�''�'
}
```
