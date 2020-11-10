From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes: certmgr.service fails on pre start because of legacy Common Name field
Date: Tue, 10 Nov 2020 02:27:52 +0000
Message-ID: <96083.c724408815@nixpkgs.nixlore.dev>
In-Reply-To: <96083@nixpkgs.nixlore.dev>
References: <96083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96083#issuecomment-724408815
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is sort of fixed in https://github.com/NixOS/nixpkgs/pull/96446 but as mentioned in a comment

> Actually this is not entirely true, because easyCerts users still need to rotate/re-issue their certificates. I don't know if we need to write a specific guide for that?

For our cluster, we had to first recreate the cfssl api certs by deleting `/var/lib/cfssl/cfssl*` then restarting `cfssl.service`. Afterwards, we deleted all the certs in `/var/lib/kubernetes/secrets` and restarted `certmgr.service`. Unfortunately, doing so invalidates all service tokens so we had to delete all the old service token secrets and restart anything using said secrets.

I'm not sure if that's the most optimal way of going about it. `certmgr` doesn't have an option to force renew certs which is why we just deleted them but maybe something like running `certmgr` with `GODEBUG=x509ignoreCN=0` and temporarily reducing the expiry in the config would also work without completely having to reset the PKI.
