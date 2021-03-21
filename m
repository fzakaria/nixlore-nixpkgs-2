From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Sun, 21 Mar 2021 14:07:11 +0000
Message-ID: <113994.c803587289@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#issuecomment-803587289
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I navigate to 127.0.0.1:8083 calibreweb asks for the location of the db.
> So it seems that the setting for the calibre library is ignored.

Did you restart `calibre-web` service after you copied your DB to the VM? This is an unfortunate peculiarity in `calibre-web` - it simply resets the setting if it can't find valid Calibre DB at the specified path. This is exactly the reason why I restart it in the tests.
