From: "AndrewGMorgan" <AndrewGMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Wed, 27 Jan 2021 16:15:44 +0000
Message-ID: <108228.c768397067@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-768397067
X-GitHub-Login: AndrewGMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I would have suggested using the iab abstraction in libcap (introduced in libcap-2.33). What you are trying to do would then look like this:

cap_t working = cap_get_proc();
cap_iab_t iab = cap_iab_init();
cap_iab_fill(iab, CAP_IAB_AMB, working, CAP_PERMITTED);
cap_iab_set_proc(iab);
cap_free(iab);
cap_free(working);
