From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 20.0.5 -> 21.1.1
Date: Sat, 22 Apr 2023 10:11:07 +0000
Message-ID: <219010.c1518587338@nixpkgs.nixlore.dev>
In-Reply-To: <219010@nixpkgs.nixlore.dev>
References: <219010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219010#issuecomment-1518587338
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz - I suspect the failing tests are due to the change in metrics provider moving from 20.x to 21: https://www.keycloak.org/docs/latest/upgrading/index.html#keycloak-uses-micrometer-for-metrics 

Does this sound right? 
If so, bumping the keycloak-metrics-api to 3.0.0 ( "adds support for Keycloak 21"- [link](https://github.com/aerogear/keycloak-metrics-spi/releases/tag/3.0.0) ) may be sufficient; alternatively, we can move testing metrics to a separate test/similar. What's your preference?
