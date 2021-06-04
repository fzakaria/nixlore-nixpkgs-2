From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_u2f: 1.1.0 -> 1.1.1
Date: Fri, 04 Jun 2021 23:05:40 +0000
Message-ID: <125566.c855090117@nixpkgs.nixlore.dev>
In-Reply-To: <125566@nixpkgs.nixlore.dev>
References: <125566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125566#issuecomment-855090117
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a problem in the fuzz targets it builds and those aren't of use to users anyway.
```
  # a no-op makefile to prevent building the fuzz targets
  postConfigure = ''
    cat > fuzz/Makefile <<EOF
    all:
    install:
    EOF
  '';
```
fixes it. No, I couldn't find a more elegant way.

(I realize the irony of proposing darwin fixes for something in `pkgs/os-specific/linux` before anyone points that out...)
