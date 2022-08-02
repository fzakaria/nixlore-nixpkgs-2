From: "auchter" <auchter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: add default for tlsCertificate
Date: Tue, 02 Aug 2022 15:57:47 +0000
Message-ID: <184845.c1202894299@nixpkgs.nixlore.dev>
In-Reply-To: <184845@nixpkgs.nixlore.dev>
References: <184845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184845#issuecomment-1202894299
X-GitHub-Login: auchter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably also be done for tlsCertificateKey, as well as making the configuration depend on both:

With your proposal, specifying `tlsCertificate` without `tlsCertificateKey` would silently result in the generated configuration *not* having any TLS configuration at all, which to me would be surprising. Whereas with the current state of this PR, this would result in an error saying `tlsCertificateKey` is used but not defined; not great, but it at least points towards the fact that there's a configuration issue (since `tlsCertificate` and `tlsCertificateKey` are both required to enable TLS).

Perhaps a better route would be to add an explicit assertion that these are either both null, or both non-null? Thoughts?
