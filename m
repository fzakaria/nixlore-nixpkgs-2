From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 11 Oct 2020 18:24:27 +0000
Message-ID: <100155.c706746505@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-706746505
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the FQDN attribute is meant as a convenience option, requiring to do some checking for not being null kinda defeats its purpose. Also, joining `hostName` and `domain` manually isn't a lot of typing ;-)

On the other hand, silently skipping the domain and only returning `networking.hostName` is also dangerous - Just by reading its option name I'd imply it wouldn't silently fallback to that if the domain isn't set.

Can we do some exploration in the current NixOS modules code?

If we introduce such an option, it should fail loudly, and maybe with a meaningful and traceable error message.

Things like `options.services.dnscrypt-wrapper.providerName` could make use of such an option.
