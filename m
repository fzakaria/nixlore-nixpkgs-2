From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 01 May 2023 17:17:44 +0000
Message-ID: <227230.c1529972813@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-1529972813
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, this is what I thought at first :) 
but it turns out that the `ESPHOME_USE_SUBPROCESS` is not working when using for esp-idf (because as you noted, the esp-idf script itself does `subprocess.check_output` , I believe this falls into a esphome issue.

Because the platformio package uses a fhsEnv, it's actually working with esp-idf... Only when used in conjuction with esphome does it not work.

I guess a solution would be to use a fhsEnv for esphome as well (and the ESPHOME_USE_SUBPROCESS could be removed - or not).
