From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM doesn't work with fingerprint login (fprintd)
Date: Sun, 24 Dec 2023 00:50:04 +0000
Message-ID: <239770.c1868402338@nixpkgs.nixlore.dev>
In-Reply-To: <239770@nixpkgs.nixlore.dev>
References: <239770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239770#issuecomment-1868402338
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue recently, and my workaround is to have
```nix
security.pam.services.login.fprintAuth = false;
```

This disables fingerprint login, but keeps fingerprint unlock.
