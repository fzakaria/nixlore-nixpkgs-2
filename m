From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 18:35:33 +0000
Message-ID: <209192.c1373992125@nixpkgs.nixlore.dev>
In-Reply-To: <209192@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#issuecomment-1373992125
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Captura de tela_2023-01-06_15-37-41](https://user-images.githubusercontent.com/15693688/211076994-40f16d27-829b-43b7-becb-84549a5920b5.png)

I found a bug while implementing the `settings` option. The way cockpit have been built until now it looks for it's config file inside its $out. I had pass a flag to ./configure and rework some patches.

I am just doing my final smoke test using nginx subdomains to reverse proxy it and see if it doesnt throw that cors error.

![Captura de tela_2023-01-06_15-40-48](https://user-images.githubusercontent.com/15693688/211077457-0f996d03-24d8-4833-937b-26dfde78f814.png)

Edit 1: These domains are all routed through an internal and restricted software defined network. I don't set up SSL inside it because it would be redundant because the traffic is already encrypted.
