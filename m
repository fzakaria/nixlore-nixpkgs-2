From: "jacekkow" <jacekkow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong NVM checksum for I219-V ethernet controller
Date: Tue, 01 Jul 2025 12:55:59 +0000
Message-ID: <202067.c3023906695@nixpkgs.nixlore.dev>
In-Reply-To: <202067@nixpkgs.nixlore.dev>
References: <202067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202067#issuecomment-3023906695
X-GitHub-Login: jacekkow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! So it seems that your affected by both(!) issues (checksum valid bit unset AND checksum equal to 0xFFFF) but on Adler Lake (12th gen Adler Lake rather that 11th Tiger Lake).

Either patch (no need for both) should work if you change `e1000_pch_tgp` to `e1000_pch_adp`. Could you check that? I'll try to send a patch upstream once the current ones are merged.
