From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: add an option loadCredential
Date: Fri, 08 Apr 2022 07:53:08 +0000
Message-ID: <164135.c1092560373@nixpkgs.nixlore.dev>
In-Reply-To: <164135@nixpkgs.nixlore.dev>
References: <164135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164135#issuecomment-1092560373
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think deprecating `environmentFile` is a good idea. `LoadCredential` just loads a file to a secret directory so services with `DynamicUser` enabled can read it without permission issue. It cannot substitute secrets in the config file. The `client_api.registration_shared_secret` option cannot currently be passed in another file. If you want to connect a remote PostgreSQL database. you will need to pass the password in `*.database.connection_string` in a way like `postgresql://user:password@hostname/database`.
> 
> I agree with adding the `loadCredential` option, but I don't think it is a replacement for `environmentFile`.

You are right. Some options in the `config.yaml` need to be string instead of path. They cannot be substituted using our current module. I missed that.

Using `LoadCredential` for those options is still possible, e.g. we can substitute secrets in `ExecStart` phase, but not in `ExecStartPre` due to https://github.com/systemd/systemd/issues/19604 . I personally don't use those options, so I'll leave it for someone to make another PR.
