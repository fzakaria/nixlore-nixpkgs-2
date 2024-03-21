From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 21 Mar 2024 19:27:27 +0000
Message-ID: <234651.c2013447156@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2013447156
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that introducing two separate function makes documentation easier and proceeded with the above proposal. I don't have to explain why `extendMkDerivation` is not *extending* the arguments the way `lib.extend` does -- now it is.

`lib.extendMkDerivation` is now a wrapper around `<pkg>.overrideAttrs`, which passes all the input arguments plus custom updates to the base build helper, while the previous implementation is renamed `lib.adaptMkDerivation`. The latter is described as a workaround to the unable-to-pass arguments of existing build helper definitions.
