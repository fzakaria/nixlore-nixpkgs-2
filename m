From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty list leads to non-existent CapabilityBoundingSet
Date: Sat, 01 May 2021 18:50:13 +0000
Message-ID: <120617.c830677529@nixpkgs.nixlore.dev>
In-Reply-To: <120617@nixpkgs.nixlore.dev>
References: <120617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-830677529
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does that work for every option?

Sadly not. This is because of how the "~"-operator is parsed. But forcing a non-empty list could be a good alternative to a lint if we don't find a proper solution.

Can't we simply exend `attrsToSection` to special case `[] -> ""`? Or are we somehow relying on the fact that an empty list produces no entries?
