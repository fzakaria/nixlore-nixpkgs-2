From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: recommended-proxy-headers.conf is included both globally and when using proxy_pass
Date: Tue, 06 Aug 2024 19:57:55 +0000
Message-ID: <156956.c2272043296@nixpkgs.nixlore.dev>
In-Reply-To: <156956@nixpkgs.nixlore.dev>
References: <156956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156956#issuecomment-2272043296
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the most obvious path is to make the global `recommendedProxySettings` just a default value for the per-location `recommendedProxySettings`. This is of course a breaking change if people are not using the NixOS module to define some of their configs. We can either just accept this and put it in the release notes or rename the global to something like `defaultRecommendedProxySettings` and then users need to take manual action and understand the change.
