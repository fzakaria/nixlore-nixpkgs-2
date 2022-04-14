From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Thu, 14 Apr 2022 07:27:50 +0000
Message-ID: <157178.c1098794768@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1098794768
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so, we **don't** link with OpenSSL (you can check the `buildInputs` of the various Belledonne Communications libraries in this very PR) because it's too heavy a dependency for mobile apps. So for cryptography we use `mbedtls` + `decaf` for elliptic curves.
