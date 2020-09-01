From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSSD Login Failed
Date: Tue, 01 Sep 2020 05:19:15 +0000
Message-ID: <94744.c684289915@nixpkgs.nixlore.dev>
In-Reply-To: <94744@nixpkgs.nixlore.dev>
References: <94744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94744#issuecomment-684289915
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just submitted a very basic test for sssd with ldap: https://github.com/NixOS/nixpkgs/pull/96885

Maybe it can help for testing with sddm.

I wonder if `enumerate = true` is needed for sddm. Maybe see: https://sssd.io/docs/users/faq.html#when-should-i-enable-enumeration-in-sssd-or-why-is-enumeration-disabled-by-default

As for pam.d, maybe we can modify the following code to add `pam_sss` conditionally if `services.sssd` is enabled.

https://github.com/NixOS/nixpkgs/blob/7bc3a08d3a4c700b53a3b27f5acd149f24b931ec/nixos/modules/services/x11/display-managers/sddm.nix#L209-L242
