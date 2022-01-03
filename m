From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.minio: init at 1.2.0
Date: Mon, 03 Jan 2022 09:59:21 +0000
Message-ID: <153296.c1003980674@nixpkgs.nixlore.dev>
In-Reply-To: <153296@nixpkgs.nixlore.dev>
References: <153296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153296#issuecomment-1003980674
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have more details on the Darwin failure @zowoq?

For now, we assume that all providers support all platforms. In order to add that distinction one would need to : 
* Add an optional `platforms` attribute to the providers.json
* Reflect that onto the provider `meta.platforms` or default to all platforms.
* Change the `terraform.full` to filter out all the providers that don't match the current platform.
