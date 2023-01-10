From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] MariaDB: 10.9.4, 10.8.6, 10.6.11, 10.5.18 and 10.4.27
Date: Tue, 10 Jan 2023 11:53:55 +0000
Message-ID: <200197.c1377146958@nixpkgs.nixlore.dev>
In-Reply-To: <200197@nixpkgs.nixlore.dev>
References: <200197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200197#issuecomment-1377146958
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 @uri-canva

Adding:
```nix
++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionAtLeast version "10.6") [
        # workaround for https://jira.mariadb.org/browse/MDEV-29925
        "-Dhave_C__Wl___as_needed="
```

on line 99 fixes the build on darwin for me. I got this from the workaround mentioned in https://jira.mariadb.org/browse/MDEV-29925.
