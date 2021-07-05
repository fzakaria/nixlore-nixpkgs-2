From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 00:52:18 +0000
Message-ID: <119719.r698711495@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#pullrequestreview-698711495
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All in all it's a LGTM from me, my comments are still worthwhile to read though.

One general thing we need to decide on dealing with: As the nginx config ties the three components (seafhttp, seahub via gunicorn, media served directly, and later hopefully seafdav) together, I'd consider it as an essential part of the service and would not like to rely on the users (admins) to configure this manually.
The least we can do is provide an example nginx config in the NixOS manual, although this is then prone to becoming outdated. Can we instead somehow expose a baseline attribute set nginx configuration to be optionally enabled and used? While at the same time keeping the choice of other frontend http servers open to the admin?

Thanks for your persistence, let's get this into 21.11! Thus we need to keep in mind to add at least some release notes about seafile for 21.11, possibly in a follow up PR.

Reviewed-by: schmittlauch <schmittlauch@users.noreply.github.com>
