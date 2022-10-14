From: "sr-gi" <sr-gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add teos package (The Eye of Satoshi) with clightning watchtower plugin
Date: Fri, 14 Oct 2022 18:59:58 +0000
Message-ID: <195782.c1279356285@nixpkgs.nixlore.dev>
In-Reply-To: <195782@nixpkgs.nixlore.dev>
References: <195782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195782#issuecomment-1279356285
X-GitHub-Login: sr-gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys

> ...
> test retrier::tests::test_manage_retry_unreachable ... FAILED
> ...
> ---- retrier::tests::test_manage_retry_unreachable stdout ----
> thread 'retrier::tests::test_manage_retry_unreachable' panicked at 'assertion failed:
> wt_client.lock().unwrap().towers.get(&tower_id).unwrap().status.is_unreachable()', watchtower-plugin/src/retrier.rs:518:9

That check is performed after a sleep to externally check the state of the retrier. It could be the case that the sleep is not big enough depending on the architecture and the check is performed before the state of the retrier has changed :S

Do you have any good way of reproducing this? I'd love to test this myself, and even add `darwin+aarch64` to our test matrix
