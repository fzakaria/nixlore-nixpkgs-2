From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tests executed on source instead of artifacts
Date: Tue, 18 May 2021 18:17:14 +0000
Message-ID: <123561.c843417364@nixpkgs.nixlore.dev>
In-Reply-To: <123561@nixpkgs.nixlore.dev>
References: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-843417364
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/${python.sitePackages}` is currently already the first entry of PYTHONPATH. But still the python interpreter always prepends the current directory to `sys.path`. Maybe we can configure/wrap the interpreter to not do that.
