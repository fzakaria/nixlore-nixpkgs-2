From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix the syntax error on tt-rss config file
Date: Sat, 11 Dec 2021 13:05:07 +0000
Message-ID: <148696.c991636916@nixpkgs.nixlore.dev>
In-Reply-To: <148696@nixpkgs.nixlore.dev>
References: <148696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148696#issuecomment-991636916
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added handling for unix password:

- No password at all: `putenv('TTRSS_DB_PASS=' );`
- Password explicitly set in nix: `putenv('TTRSS_DB_PASS=' . 'foo');`
- Using a password file: `putenv('TTRSS_DB_PASS=' . file_get_contents('/etc/nixos/system/services/ttrss/db'));`
