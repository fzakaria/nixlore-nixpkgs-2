From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 11:07:43 +0000
Message-ID: <221108.c1495777377@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1495777377
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU if `allow-query` isn't specified per-zone (change from this PR), then the global `allow-query` is used if used. The module defines an ACL called `cachenetworks` (which defaults to `127.0.0.0/24`) and that is globally used for `allow-query`. That means that there's in fact a behavioral change because `any` isn't the case anymore.
