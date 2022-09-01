From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document `security.acme.certs.<name>.directory` configuration value
Date: Thu, 01 Sep 2022 20:57:30 +0000
Message-ID: <189349.c1234773538@nixpkgs.nixlore.dev>
In-Reply-To: <189349@nixpkgs.nixlore.dev>
References: <189349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189349#issuecomment-1234773538
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This key is still very much in use, however it is intended to be read-only and is used by other services to get the installation location for the relevant certificates.

I don't know if there's a better way to mark an option as read-only but looking at the option's documentation it could be updated to clarify how it works.

The `security.acme.directory` is indeed deprecated as /var/lib/acme became the hard-set path for acme certs. If you would like to make your certs available in another directory the best way to do it is to simply copy them in the postRun script.
