From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireless: fix failure on missing config file
Date: Mon, 30 Jan 2023 14:34:06 +0000
Message-ID: <212685.c1408729948@nixpkgs.nixlore.dev>
In-Reply-To: <212685@nixpkgs.nixlore.dev>
References: <212685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212685#issuecomment-1408729948
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm disappointed that my feedback was dismissed without consideration

I did consider your suggestion and I tried to explain why I don't think an additional test is useful.
Since you gave my comment a thumb up I assumed you had agreed with this; sorry, I didn't mean to dismiss you.

I'll explain further: when changing a NixOS module one should ideally run all related tests to make sure it won't break any functionality. So, whether this case is tested in `nixosTests.wpa_supplicant` or `nixosTests.connman` it shouldn't matter. Also, testing this in `nixosTests.wpa_supplicant` or elsewhere would require starting an additional VM or building a specialised config: quite expensive for a redudant check.

> I consider it poor practice.

Given the issue has been up a week, that nobody else commented on the PR, the fix is trivial and I am the only maintainer of this module, I don't think it's inappropriate.
