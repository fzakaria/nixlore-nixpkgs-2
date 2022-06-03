From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: when updating to 22.05 from 21.11: The option `services.miniflux.adminCredentialsFile' is used but not defined.
Date: Fri, 03 Jun 2022 00:02:56 +0000
Message-ID: <175921.c1145457587@nixpkgs.nixlore.dev>
In-Reply-To: <175921@nixpkgs.nixlore.dev>
References: <175921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175921#issuecomment-1145457587
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you don't define an `adminCredentialsFile`, which is now mandatory as noted in the release notes:

> `services.miniflux.adminCredentialFiles` is now required, instead of defaulting to admin and password. 

the default up til then stored the (weak) admin password in the (world-readable) store, which is not ideal. create a file with the credentials in the format of the old `miniflux-admin-credentials` and point the option there, then things should work.
