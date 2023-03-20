From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: avoid testing DES-encrypted passwords
Date: Mon, 20 Mar 2023 13:28:10 +0000
Message-ID: <222022.r1348529635@nixpkgs.nixlore.dev>
In-Reply-To: <222022@nixpkgs.nixlore.dev>
References: <222022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222022#pullrequestreview-1348529635
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

When using a custom passwd/shadow file for dovecot, the command `doveadm pw` generates a bcrypt based hash by default - even before the libxcrypt changes. I don't think anyone still uses DES and if they do, they should upgrade anyways (e.g. because only the first 8 characters of the plain password are actually hashed).

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
