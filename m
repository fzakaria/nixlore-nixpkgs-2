From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-09-15
Date: Mon, 03 Oct 2022 12:44:40 +0000
Message-ID: <191333.c1265386722@nixpkgs.nixlore.dev>
In-Reply-To: <191333@nixpkgs.nixlore.dev>
References: <191333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191333#issuecomment-1265386722
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`poetry` and `python3Packages.poetry` have no relationship. The former uses `poetry2nix` and that needs to be updated to pass setuptools where appropriate. This is due to 8895944c571bb37800e7c4641f2495dc21d0ed68, which prevents accidentally passing setuptools into the python builder.

You can try to use `python3Packages.poetry` for the time being.
