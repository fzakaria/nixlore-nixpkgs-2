From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: re-add option to control the browser backend
Date: Mon, 27 Jul 2020 23:58:37 +0000
Message-ID: <93336.c664698138@nixpkgs.nixlore.dev>
In-Reply-To: <93336@nixpkgs.nixlore.dev>
References: <93336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93336#issuecomment-664698138
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with this is that qutebrowser on NixOS has been using the webengine backend for some time. This change suddenly changes to webkit by default, which causes the user to loose their sessions and breaks websites which were working just fine. It's not a big deal for us running NixOS unstable since we expect things to break sometimes, but when this change gets released it will be a problem for qutebrowser users.

Given the qutebrowser devs recommend using webengine, I think it's best to make webengine the default, while still allowing the option to use webkit.
