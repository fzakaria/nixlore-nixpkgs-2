From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Wed, 02 Nov 2022 12:10:58 +0000
Message-ID: <199150.rc1011660270@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.9d7e9c5965c7@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.9d7e9c5965c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1011660270
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
> @@ -192,14 +168,6 @@ in {
>              )
>  
>  
> -
> -    with subtest(f"Successful notifiers provision with {nodeOld[0]}"):

We haven't actually deprecated notifiers provisioning completely, we just put up a warning about it. Please don't remove the test. We can still test the behaviour if we move the notifiers provisoning into `nodeNix`.
Also, since we removed the `nodeOld`, we can now write all of the tests inside of the `for nodeInfo in [nodeNix, nodeYaml]` loop. That would look quite a bit cleaner.
