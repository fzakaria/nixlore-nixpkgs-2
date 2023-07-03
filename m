From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Mon, 03 Jul 2023 19:49:56 +0000
Message-ID: <241313.c1619064926@nixpkgs.nixlore.dev>
In-Reply-To: <241313@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#issuecomment-1619064926
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just another design:
What can be done is naming the top level attribute molecule and have it reference molecule-plugins so when someone install molecule it get a working molecule + plugins. Something like we have for clang: clang is a top level attribute that pull a raw clang-unwrapped.
We can't test plugins without molecule:
https://github.com/ansible-community/molecule-plugins/blob/73bc48af6ea00a54ae9e4bcdcf02e918f45c31c8/src/molecule_plugins/docker/driver.py#L25-L27
molecule is a package that provide core functionality so testing without molecule can't works.
However molecule without molecule plugins can be tested by (and might be useful for) someone writing a custom plugin.


The design you choosed is similar to python.withPackages (p: [ ansible ])

So just take note of my remark on commit notation and I will test when I get back to work.

Do you want to implement (maybe in another PR) the install of specifics plugins:
`pip3 install 'molecule-plugins[azure]'`
