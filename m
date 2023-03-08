From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: use crossplane to test the output
Date: Wed, 08 Mar 2023 22:05:57 +0000
Message-ID: <219247.c1460939675@nixpkgs.nixlore.dev>
In-Reply-To: <219247@nixpkgs.nixlore.dev>
References: <219247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219247#issuecomment-1460939675
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that the line where the error occurs at is:
> 
> ```
> proxy_pass ;;;;
> ```
> 
> I looked at the documentation for the [proxy module's `proxy_pass`](https://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_pass) command and it looks like it requires an argument so we just need to change it.

It looks like that is a test that is intentionally supposed to fail at runtime (in `specialisation.reloadWithErrorsSystem.configuration`)

Perhaps we just need to add an escape hatch to turn off syntax checking, or we could make that test use something that isn't a syntax error but still fails `nginx -t` (e.g. including a non-existent file)
