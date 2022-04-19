From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch pgadmin4 on master
Date: Tue, 19 Apr 2022 19:10:57 +0000
Message-ID: <169322.c1102994211@nixpkgs.nixlore.dev>
In-Reply-To: <169322@nixpkgs.nixlore.dev>
References: <169322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169322#issuecomment-1102994211
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. Even with an update to 6.8 the tests partially fail for pgadmin.
Trying the updated pgadmin in a VM results in me not being able to login. I just get a json response.

The reason are the updates of `Flask` and `Werkzeug`. 
When reverting those to the version `2.0.3` pgadmin4 v6.8 is able to pass the tests and I can login within a VM.

I am unsure how to continue from here. Adding an override for Flask and/or Werkzeug within the pgadmin4 derivation results in duplicate packages and errors.

@SuperSandro2000 maybe you have an idea? I can only think of downgrading Nix-wide
