From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: add an option loadCredential
Date: Fri, 08 Apr 2022 00:17:42 +0000
Message-ID: <164135.c1092320674@nixpkgs.nixlore.dev>
In-Reply-To: <164135@nixpkgs.nixlore.dev>
References: <164135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164135#issuecomment-1092320674
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think deprecating `environmentFile` is a good idea. `LoadCredential` just loads a file to a secret directory so services with `DynamicUser` enabled can read it without permission issue. It cannot substitute secrets in the config file. The `client_api.registration_shared_secret` option cannot currently be passed in another file. If you want to connect a remote PostgreSQL database. you will need to pass the password in `*.database.connection_string` in a way like `postgresql://user:password@hostname/database`.

I agree with adding the `loadCredential` option, but I don't think it is a replacement for `environmentFile`.
