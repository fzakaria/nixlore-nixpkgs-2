From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Mon, 16 Aug 2021 14:51:50 +0000
Message-ID: <100419.c899574622@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-899574622
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added 
```
  postInstall = ''
    ln -s $out/bin/smtpctl $out/sbin/makemap
  '';
```
to the opensmtpd derivation.

When I install the derivation, executing `makemap` returns 
```
makemap: unknown group smtpq
```

I will investigate what is the meaning of this group.
