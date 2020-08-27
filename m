From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Thu, 27 Aug 2020 10:06:29 +0000
Message-ID: <96306.c681854351@nixpkgs.nixlore.dev>
In-Reply-To: <96306@nixpkgs.nixlore.dev>
References: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306#issuecomment-681854351
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works as intended. Pinentry is a multi-output derivation, and if for some reason you need to rebuild it, you need to pass in all dependencies. The different outputs contain the respective flavors, so just *substituting* (not building) the gtk flavor wouldn't pull in the qt libraries.
