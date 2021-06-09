From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligjpeg-turbo: v7 and 8 abi compatibility
Date: Wed, 09 Jun 2021 17:33:44 +0000
Message-ID: <126383.c857895051@nixpkgs.nixlore.dev>
In-Reply-To: <126383@nixpkgs.nixlore.dev>
References: <126383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126383#issuecomment-857895051
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me; I requested one update to the comment (see above).

@nh2 I just added a build-time assertion as both flags cannot be added at the same time

From what I saw, there are three libjpeg implementations: libjpeg, mozjpeg and libjpeg-turbo.

The traditional implementation was libjpeg v6, v7 and v8 and it become the API "standard":

![image](https://user-images.githubusercontent.com/47480384/121401369-43492100-c91e-11eb-9acc-9e4267e22513.png)

Then libjpeg-turbo added many features and improvements over time, but it required changing the API and it's currently incompatible with the libjpeg "standard" API.

Those flags allows people to compile the libjpeg-turbo backend but being compatible with the original API so applications that use the "standard" API can benefit from it

![image](https://user-images.githubusercontent.com/47480384/121401665-9b802300-c91e-11eb-9570-589b4b661260.png)
