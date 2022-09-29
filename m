From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Thu, 29 Sep 2022 12:11:18 +0000
Message-ID: <191532.c1262188503@nixpkgs.nixlore.dev>
In-Reply-To: <191532@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#issuecomment-1262188503
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The frontend fails to build after rebasing onto master.

Weird, we are using `nodejs-16_x` in `buildInputs`. Could it be that `nodePackages.yarn` uses Node 18.9 and it is picking up that one instead?

EDIT: yup, `nodejs = hiPrio nodejs-18_x;` and `yarn` takes `nodejs` as an input, that does seem to be the source of this error.
