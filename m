From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module/options request: filebrowser
Date: Sat, 25 Nov 2023 22:12:07 +0000
Message-ID: <236165.c1826430528@nixpkgs.nixlore.dev>
In-Reply-To: <236165@nixpkgs.nixlore.dev>
References: <236165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236165#issuecomment-1826430528
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested your module and it appears to be running correctly. I would support you submitting a PR to upstream this.

The only comment I have on the implementation is that the `services.filebrowser.baseUrl` option example is misleading/incorrect, since `baseurl` upstream seems to actually be a base url path like `/filebrowser` rather than a FQDN like the example suggests (there doesn't appear to be documentation for what `baseurl` actually does in the upstream docs other than "base url").

When I set `baseUrl` to a FQDN like the example suggests, the filebrowser UI was attempting to make requests to `https://filebrowser.mydomain.com/filebrowser.mydomain.com`, setting this to `""` fixed the issue.
