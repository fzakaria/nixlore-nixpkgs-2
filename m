From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: Update and add config options
Date: Tue, 20 Jun 2023 10:21:42 +0000
Message-ID: <238472.c1598509498@nixpkgs.nixlore.dev>
In-Reply-To: <238472@nixpkgs.nixlore.dev>
References: <238472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238472#issuecomment-1598509498
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be because I set some options to `null` instead of the empty string, which the `.ini` format converts to `option=null` instead of `option=`. I expected the `.ini` format to convert nulls to empty strings for some reason.

This applies to the `isolation_level` option, causing grafana to try to [set it via `tx_isolation`](https://github.com/grafana/grafana/blob/2e350d13bb3cb68057584e30db480f8c837c2433/pkg/services/sqlstore/sqlstore.go#L301) (not `transaction_isolation`, which newer mysql versions understand, [this appears to be fixed on the main branch though](https://github.com/grafana/grafana/blob/d529636bc3dd9c1a091abe6af7aa59cf68de440c/pkg/services/sqlstore/sqlstore.go#L434-L435)). Because of this, the phrase `null` doesn't even appear in the error message.

One possible fix would be to include the empty string in the `type.enum`s. Another would be to somehow replace the `null`s with empty strings right before passing the config into the ini format, though I'm not sure how to do that.
