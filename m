From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: always specify either --with-suid or --without-suid build flag
Date: Sat, 18 Feb 2023 19:32:17 +0000
Message-ID: <216428.c1435752520@nixpkgs.nixlore.dev>
In-Reply-To: <216428@nixpkgs.nixlore.dev>
References: <216428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216428#issuecomment-1435752520
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me quite a while to understand what you wanted.
What about a different interface:
there are two flags: `canBeSuid` and `canBeNonSuid`, if there is only one of them pass `--with-suid` or `--without-suid`, if they are both set, pass no configure flag. add an assertion that at least one is set.
