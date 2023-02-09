From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.openssh: remove authorizedKeysCommand*
Date: Thu, 09 Feb 2023 00:35:30 +0000
Message-ID: <215397.c1423430526@nixpkgs.nixlore.dev>
In-Reply-To: <215397@nixpkgs.nixlore.dev>
References: <215397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215397#issuecomment-1423430526
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get `definition for option `services.openssh.settings.AuthorizedKeysFiles' is not of type `atom (null, bool, int, float or string)'` maybe I should revert that change after all, it's confusing to set a table instead of a string there too. 
Seems like `keyValue` accepts `listsAsDuplicateKeys = true;` as parameter. I'll see if I can create something that makes sense with it otherwise I'll revert the AuthorizedKeysFiles change

Note to myself: 
AuthorizedKeysFiles on several lines doesn't work, it has to be on one line with entries separate by spaces.
