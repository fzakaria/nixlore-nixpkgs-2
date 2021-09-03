From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Fri, 03 Sep 2021 12:18:31 +0000
Message-ID: <136405.c912494873@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#issuecomment-912494873
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit more testing on another production app I am running. Having `-start_epmd false` will prevent the starting of the adhoc epmd. However if no epmd is running the app will fail to start. The default options for an elixir release make it need an epmd somehow.

So I don't think there should be a flag to disable epmd because it wouldn't be true.
I personally like adding `-start_epmd false` to the vm args and having pleroma depend on the global epmd instead.

The only problem is that the migration will be problematic for current users. If we deploy such a change, nix will take down the existing pleroma service, however that won't take down the ad hoc epmd. So starting the new configuration, the epmd global service will fail. As long as the existing users are aware that they will need to manually kill the existing epmd service, then that is fine.
