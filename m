From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Tue, 14 Jun 2022 20:47:02 +0000
Message-ID: <158044.c1155696530@nixpkgs.nixlore.dev>
In-Reply-To: <158044@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#issuecomment-1155696530
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a 0.16.3-2-master release for gamehub on https://github.com/tkashkin/GameHub/releases which says it fixes building with newer Vala.

I figured out why `nixpkgs-review` was behaving differently. By default, it rebases the branch on top of `master`, so it's compiling using latest version of all build inputs. Newer vala got merged in between. More information at https://github.com/Mic92/nixpkgs-review#checkout-strategy-recommend-for-r-ryantm--cachix

Using the command `nixpkgs-review pr --checkout commit 158044` to build gamehub using the inputs from its branch version gives a success.
