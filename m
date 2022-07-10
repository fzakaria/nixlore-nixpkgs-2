From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Sun, 10 Jul 2022 19:18:53 +0000
Message-ID: <165183.c1179783513@nixpkgs.nixlore.dev>
In-Reply-To: <165183@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#issuecomment-1179783513
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the default tokenizer and tried to `nominatim import` something, which failed because of the database version mismatch. I set `services.postgresql.package` to `postgresql`.
I also found that none of the python modules were found. This leads me to believe, that you never tried to execute `nominatim import`. How are you using Nominatim? Patch https://github.com/Luflosi/nixpkgs/commit/d3568d1015b666a0c342d14d215d99e45923c9f5 works for me but I presume that it would break your use case because of the removed `propagatedBuildInputs`?
