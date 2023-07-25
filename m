From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locale problems after recent update
Date: Tue, 25 Jul 2023 20:42:57 +0000
Message-ID: <245393.c1650532982@nixpkgs.nixlore.dev>
In-Reply-To: <245393@nixpkgs.nixlore.dev>
References: <245393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245393#issuecomment-1650532982
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, found the problem. I was overriding `i18n.supportedLocales` and didn't have `C.UTF-8/UTF-8` there. It somehow worked before the update, but broke after. Adding it to supportedLocales fixed the problem.
