From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stestr: init 3.2.0
Date: Mon, 06 Sep 2021 02:42:13 +0000
Message-ID: <136470.c913295931@nixpkgs.nixlore.dev>
In-Reply-To: <136470@nixpkgs.nixlore.dev>
References: <136470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136470#issuecomment-913295931
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason you don't include the openstack-hacking package in this pr, so we can work on the infinite recursion here?

In a few packages tests work properly. But as tests are enabled in more packages it is going to loop. Even using (openstack-hacking.overridePythonAttrs (oldAttrs: rec { doCheck = false; })) and `passthru.tests`. I have a lot of working tests already. Do you want me to push them as well? But as I said, as we add more of them, and workaround things, it is still going to break, at least this was my experience. It gets ugly. :)
