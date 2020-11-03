From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: allow declarative bucket creation
Date: Tue, 03 Nov 2020 17:13:14 +0000
Message-ID: <89559.c721263152@nixpkgs.nixlore.dev>
In-Reply-To: <89559@nixpkgs.nixlore.dev>
References: <89559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89559#issuecomment-721263152
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built on @JosephLucas's excellent expression above to make this fuller example:

https://gist.github.com/expipiplus1/1bf5eea2ac58458134a6c0f9c15afd78

It sets up a minio instance with a specified user and bucket. There were a couple of important things to do to get it to work reliably, the `ExecStartPost` bit to make the config service wait until things were healthy and some picky nginx settings.

Hope this helps someone. Perhaps it would make a good addition to the existing minio service? @bachp ?
