From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: Reduce forking
Date: Thu, 24 Jun 2021 15:20:15 +0000
Message-ID: <127744.c867725853@nixpkgs.nixlore.dev>
In-Reply-To: <127744@nixpkgs.nixlore.dev>
References: <127744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127744#issuecomment-867725853
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, same output. 
```
      diskUsage=$(find . ! -type d -print0 | du --files0-from=- --apparent-size --block-size "${blockSize}" | cut -f1 | sum_lines)
      echo diskUsage fork $diskUsage
      diskUsage=$(find . ! -type d -exec 'du' '--apparent-size' '--block-size' "${blockSize}" '{}' ';' | cut -f1 | sum_lines)
      echo diskUsage stdin $diskUsage
```
result:
```
diskUsage fork 309407
diskUsage stdin 309407
```
