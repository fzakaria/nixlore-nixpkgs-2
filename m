From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya: 0.7.1 -> 0.7.3
Date: Mon, 01 May 2023 18:33:04 +0000
Message-ID: <229320.rc1181786224@nixpkgs.nixlore.dev>
In-Reply-To: <229320.rc1181748466@nixpkgs.nixlore.dev>
References: <229320@nixpkgs.nixlore.dev> <229320.rc1181748466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229320#discussion_r1181786224
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -10,37 +10,45 @@
>  , libiconv
>  , openssl
>  , notmuch
> +, withRusttlsTls ? true
> +, withRusttlsNativeCerts ? withRusttlsTls
> +, withNativeTls ? false

I would argue on this one, except if there is Nix guidelines I am not aware of. [Rust API Guidelines](https://rust-lang.github.io/api-guidelines/naming.html) use `UpperCamelCase` and it makes sense to me. You lose case information, but you gain readability. Imagine the IMAP ID sequence, `IMAPIDSeq` is way less understandable than `ImapIdSeq`.

> In UpperCamelCase, acronyms and contractions of compound words count as one word: use Uuid rather than UUID, Usize rather than USize or Stdin rather than StdIn.
