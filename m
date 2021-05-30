From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: don't use --reuse-key
Date: Sun, 30 May 2021 14:47:20 +0000
Message-ID: <124950.c851011699@nixpkgs.nixlore.dev>
In-Reply-To: <124950@nixpkgs.nixlore.dev>
References: <124950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124950#issuecomment-851011699
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed this in Matrix with the ACME team and the recollection was that we kept --reuse-key to support HPKP back in like 20.03.  Beyond the security concerns, from a functional/operations perspective:

- HPKP has been deprecated
- It is otherwise very difficult to remove the option (versus how easy it is to add, as you demonstrated)
- The key changes when you change a configuration option (like extraDomains) anyway, and we haven't had any complaints about key reuse despite that.

So yes - we should merge this however would you be able to add an entry to the release changelog explaining this? Then I can approve it :) 

EDIT: Please add to 21.05 changelog, this is worth backporting.
