From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: misc updates
Date: Mon, 03 Jan 2022 09:49:57 +0000
Message-ID: <153206.c1003976150@nixpkgs.nixlore.dev>
In-Reply-To: <153206@nixpkgs.nixlore.dev>
References: <153206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153206#issuecomment-1003976150
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it's only using binary releases have you thought about importing the entire registry automatically?

I did a manual import of the top official providers, but automating that sounds good.

> We should look at switching to the $owner.$provider namespacing here, it would make dealing with forked/replacement providers much easier.

I think for nixpkgs, we want to encourage maintaining a single version of each provider. And then provide options for users to override. That's why I exposed terraform-providers.mkProviers, to make that kind of activity easier. Maybe a `mkBinaryProvider` can also be added for that purpose.
