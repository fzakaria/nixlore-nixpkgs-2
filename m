From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Issuing multiple certificates fails due to wrong file permissions
Date: Sat, 06 Jun 2020 14:38:45 +0000
Message-ID: <89502.c640071304@nixpkgs.nixlore.dev>
In-Reply-To: <89502@nixpkgs.nixlore.dev>
References: <89502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89502#issuecomment-640071304
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From discussions on IRC with @emilazy, we feel there's actually more cases where people _would_ want the private key to be read by multiple services than not. Consider the case where you have 1 domain and multiple services (web server, email, etc), you would want all those services to have access to the key.

We can still solve for your case too by simply keeping the group option and defaulting it to the acme group. We would just recommend adding other service accounts to the acme group for most cases rather than using a service account's group.
