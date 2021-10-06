From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow configuring root as the owner of acme certificate files
Date: Wed, 06 Oct 2021 20:18:36 +0000
Message-ID: <140709.c937054591@nixpkgs.nixlore.dev>
In-Reply-To: <140709@nixpkgs.nixlore.dev>
References: <140709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140709#issuecomment-937054591
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been [discussed before](https://github.com/NixOS/nixpkgs/issues/101389#issuecomment-841704851) actually. Some services like opensmtpd explicitly require certs to be owned by root. For a while, we couldn't solve this issue nicely without doing what @pennae recommends, and although the final solution of using LoadCredential still technically invokes a copy, it is at least managed by systemd and easy to implement. You could take a look at #123261 for some inspiration or the comment I linked at the start.

In terms of the original question - allowing configuring the user of the certs - this is not allowed because it complicates how certs can/should be shared across services. There is a lot of care taken to ensure that all files related to the module are owned + only readable by the acme user and the configured group with the goal of simplicity and security. Where root ownership is required LoadCredential is a feasible solution in my testing. Fwiw, before #91121 you actually could set the user, but somewhere in the discussions of #84633 and other tickets we found that there was no need for the extra complexity it induced.
