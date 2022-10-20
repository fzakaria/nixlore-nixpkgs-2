From: "Quelklef" <Quelklef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Thu, 20 Oct 2022 21:25:47 +0000
Message-ID: <188301.c1286172516@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1286172516
X-GitHub-Login: Quelklef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to relativize the paths with respect to project root? This way someone can include/exclude directories "for free" with this api, for instance by using `startsWith "./assets/"` to include all of `assets/`.

(If paths are not relativized, then you could test for `contains "/assets/"`, but this assumes we will never see some other directory called `assets`)
