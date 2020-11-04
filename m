From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Wed, 04 Nov 2020 07:18:11 +0000
Message-ID: <102594.c721557294@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-721557294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it acceptable to install three versions of Qt on anyone's system?

> I have the same question, this is like a big hammer. Currently -1

OK I don't know if this change even helps the situation, but I think it is self contradictory to pin packages to libsForQt514, while not adding the qt514 versions of these themes to people's closures. _If_ we had a qt-applications.nix, and somehow magically we'd be able to track down in this module what qt514 packages are there in someone's `environment.systemPackages`, we'd be able to smartly choose which versions of the themes to put there.

But even without a qt-applications.nix, the least we should do is to track down to the bit why some packages are pinned to qt514, and if we'd find out many _can_ use qt515, we maybe could consider that putting there only the qt515 versions of the themes is sensible, while we know that qt514 applications would want the qt514 version of the themes. Then we could maybe document in the modules' options' descriptions that one should add more qt versions of the themse to their `environment.systemPackages`, to support the themes for these applications.

We could as a start, indeed not add all of these versions of the themes and use only the qt515 versions of them. Then, we could introduce a new option that would be an array of qt versions one wishes to add the versions of the themes to their closure.

But, when I consider the scheme of this course of resolution, and thinking about what default value to give to that qt versions array, I think that we have to at least track down why packages are pinned to qt514, and find out whether it's justified or not. After that, considering how many packages are pinned righteously to qt514 we'd be able to sensibly decide whether that array of qt5 versions for the themes should include 514 or not.
