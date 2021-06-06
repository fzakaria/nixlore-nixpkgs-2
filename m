From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: Avoid including both the wrapped and unwrapped versions.
Date: Sun, 06 Jun 2021 08:11:55 +0000
Message-ID: <125669.c855358573@nixpkgs.nixlore.dev>
In-Reply-To: <125669@nixpkgs.nixlore.dev>
References: <125669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125669#issuecomment-855358573
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I even managed to find a `wrapFirefox` user that does provide the man directory: `vimb`.  However, it gets `man` into the result even **without** this piece of code, so maybe we should simply remove it.  Well, the cause is perhaps a bit too... magical:
```bash
find . -type f \( -not -name "${browserName}" \) -exec ln -sT "${browser}"/{} "$out"/{} \;
```
