From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Wed, 26 Jul 2023 11:30:41 +0000
Message-ID: <239722.c1651610306@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1651610306
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your point, however usually the more specific method with the more specific name is expected to have better performance. So maybe `sortByOrd` would be preferable here to counter that.

How difficult would it be to have only one function which automatically does the right thing depending on the data? I don't know how expensive a O(n) data walk to check is in practice, but maybe one could implement it such that it starts with sorting and falls back to the other as soon as it encounters non-comparable data?
