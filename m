From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: extend NixOS/nix#5128 workaround to 2.4+
Date: Tue, 10 May 2022 19:57:19 +0000
Message-ID: <171379.c1122803592@nixpkgs.nixlore.dev>
In-Reply-To: <171379@nixpkgs.nixlore.dev>
References: <171379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171379#issuecomment-1122803592
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that this solution pessimises performance as it's always doing a full clone, even though it's not always needed. I've been using the following for a while and, which only dose a full clone when necessary:

https://github.com/DeversiFi/nixpkgs/commit/f39d74093d5afd722c39dab844a7c34eae56921f
