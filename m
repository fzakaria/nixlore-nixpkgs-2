From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Thu, 25 Nov 2021 07:43:44 +0000
Message-ID: <147015.c978915520@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-978915520
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @karantan would it be better to add another entry to [services.httpd.mpm](https://github.com/NixOS/nixpkgs/blob/263ef4cc4146c9fab808085487438c625d4426a9/nixos/modules/services/web-servers/apache-httpd/default.nix#L584) and then update the module accordingly?

From what I understand the `services.httpd.mpm` option defines how apache will handle multi-processing. It is true that`mpm-itk` is based on prefork MPM (i.e. non-threaded) but it's main purpose is to "allows you to run each of your vhost under a separate uid and gid". I would say it's more of a security module.

That said I'm not an apache expert so I could be wrong here.
